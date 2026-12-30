#!/usr/bin/env bash
# EN: Prepares the data folder for the LinuxGSM Killing Floor 1 container:
#     - writes LinuxGSM configs (common.cfg, kfserver.cfg) from .env
#     - copies the mutator preset into serverfiles/System
#     - writes kfserver.ini (the game config) from config/kfserver.ini.template
#   Safe to run again: it rewrites the same files with values from .env.
#
#   Usage:
#     ./setup.sh                    prepare ./data (or DATA_DIR from .env)
#     ./setup.sh --dry-run          show what would be written, change nothing
#     sudo ./setup.sh --install-quadlet
#                                   also install the Podman Quadlet unit
# RU: Готовит папку данных для контейнера LinuxGSM с Killing Floor 1:
#     - записывает конфиги LinuxGSM (common.cfg, kfserver.cfg) из .env
#     - копирует набор мутаторов в serverfiles/System
#     - записывает kfserver.ini (конфиг игры) из config/kfserver.ini.template
#   Можно запускать повторно: те же файлы перезаписываются значениями из .env.
#
#   Запуск:
#     ./setup.sh                    подготовить ./data (или DATA_DIR из .env)
#     ./setup.sh --dry-run          показать, что будет записано, ничего не менять
#     sudo ./setup.sh --install-quadlet
#                                   ещё и установить юнит Podman Quadlet
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

DRY_RUN=0
INSTALL_QUADLET=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --install-quadlet) INSTALL_QUADLET=1 ;;
    -h|--help)
      case ${LC_ALL:-${LC_MESSAGES:-${LANG:-}}} in ru*) l=RU ;; *) l=EN ;; esac
      awk -v l="$l:" 'NR > 1 && !/^#/ {exit} /^# (EN|RU): / {on = $2 == l; sub(/(EN|RU): /, "")} on {sub(/^# ?/, ""); print}' "$0"
      exit 0 ;;
    *) echo "Unknown option: $arg (try --help)" >&2; exit 2 ;;
  esac
done

die() { echo "ERROR: $*" >&2; exit 1; }
say() { echo "==> $*"; }

[[ -f .env ]] || die ".env not found. Run: cp .env.example .env  and edit it."
set -a
# shellcheck disable=SC1091
. ./.env
set +a

# --- check settings · проверка настроек ---
for v in STEAM_USER STEAM_PASS SERVER_NAME SERVER_SHORT_NAME ADMIN_PASSWORD DIFFICULTY GAME_LENGTH \
         MAX_PLAYERS MAX_SPECTATORS DEFAULT_MAP MUTATORS GAME_PORT QUERY_PORT GAMESPY_PORT \
         WEBADMIN_ENABLED WEBADMIN_PORT DATA_DIR; do
  [[ -n "${!v:-}" ]] || die "$v is empty in .env"
done
# EN: These may be empty on purpose
# RU: Эти значения могут быть пустыми намеренно
export GAME_PASSWORD="${GAME_PASSWORD:-}" MOTD="${MOTD:-}" ADMIN_NAME="${ADMIN_NAME:-}" ADMIN_EMAIL="${ADMIN_EMAIL:-}"

[[ "$STEAM_PASS" != *"'"* ]] || die "STEAM_PASS must not contain a single quote"
[[ "$ADMIN_PASSWORD" != "change-me-please" ]] || echo "WARNING: ADMIN_PASSWORD is still the default. Change it in .env." >&2
for v in GAME_PORT QUERY_PORT GAMESPY_PORT WEBADMIN_PORT MAX_PLAYERS MAX_SPECTATORS GAME_LENGTH; do
  [[ "${!v}" =~ ^[0-9]+$ ]] || die "$v must be a number"
done
[[ "$DIFFICULTY" =~ ^[0-9]+(\.[0-9]+)?$ ]] || die "DIFFICULTY must be a number (1, 2, 4, 5 or 7)"
(( QUERY_PORT == GAME_PORT + 1 )) || die "QUERY_PORT must be GAME_PORT + 1"
[[ "$WEBADMIN_ENABLED" == True || "$WEBADMIN_ENABLED" == False ]] || die "WEBADMIN_ENABLED must be True or False"

DATA="$(readlink -m "$DATA_DIR")"
SYSTEM_DIR="$DATA/serverfiles/System"
LGSM_DIR="$DATA/config-lgsm/kfserver"

# EN: Replace {{NAME}} with the value of the NAME variable. Fails on unknown names.
# RU: Заменяет {{NAME}} значением переменной NAME. На неизвестном имени останавливается с ошибкой.
render() {
  LC_ALL=C awk '
    {
      out = ""; s = $0
      while (match(s, /\{\{[A-Z_]+\}\}/)) {
        name = substr(s, RSTART + 2, RLENGTH - 4)
        if (!(name in ENVIRON)) { print "unknown placeholder {{" name "}}" > "/dev/stderr"; exit 3 }
        out = out substr(s, 1, RSTART - 1) ENVIRON[name]
        s = substr(s, RSTART + RLENGTH)
      }
      print out s
    }' "$1"
}

# --- dry run: render into a temp folder and show a summary · пробный запуск: создать во временной папке и показать итог ---
if (( DRY_RUN )); then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  render config/common.cfg.template   > "$tmp/common.cfg"
  render config/kfserver.cfg.template > "$tmp/kfserver.cfg"
  render config/kfserver.ini.template > "$tmp/kfserver.ini"
  say "Dry run. Nothing is written. Target: $DATA"
  echo "  $LGSM_DIR/common.cfg     ($(wc -l < "$tmp/common.cfg") lines)"
  echo "  $LGSM_DIR/kfserver.cfg   ($(wc -l < "$tmp/kfserver.cfg") lines)"
  echo "  $SYSTEM_DIR/kfserver.ini ($(wc -l < "$tmp/kfserver.ini") lines)"
  echo "  $SYSTEM_DIR/ <- $(find mutators -type f | wc -l) mutator files"
  grep -q '{{' "$tmp"/* && die "some placeholders were not replaced"
  say "Game settings that will be used:"
  grep -E '^(ServerName|MaxPlayers|MaxSpectators|GameDifficulty|KFGameLength|bEnabled|ListenPort|Port)=' "$tmp/kfserver.ini" | sed 's/^/  /'
  grep -E '^(defaultmap|maxplayers)=' "$tmp/kfserver.cfg" | sed 's/^/  /'
  (( INSTALL_QUADLET )) && echo "  (would install /etc/containers/systemd/lgsm-killingfloor.container)"
  exit 0
fi

# --- prepare folders (the container runs the game as uid 1000) · подготовка папок (в контейнере игра работает от uid 1000) ---
say "Preparing $DATA"
mkdir -p "$LGSM_DIR" "$SYSTEM_DIR" "$DATA/log"

say "Writing LinuxGSM configs"
render config/common.cfg.template   > "$LGSM_DIR/common.cfg"
render config/kfserver.cfg.template > "$LGSM_DIR/kfserver.cfg"
chmod 600 "$LGSM_DIR/common.cfg"   # has the Steam password · здесь пароль Steam

say "Copying $(find mutators -type f | wc -l) mutator files to serverfiles/System"
cp -f mutators/* "$SYSTEM_DIR/"

say "Writing kfserver.ini"
render config/kfserver.ini.template > "$SYSTEM_DIR/kfserver.ini"

if [[ "$(id -u)" == 0 ]]; then
  chown -R 1000:1000 "$DATA"
elif [[ "$(id -u)" != 1000 ]]; then
  echo "WARNING: run as root (sudo) or as uid 1000, so the container can write to $DATA" >&2
fi

if (( INSTALL_QUADLET )); then
  [[ "$(id -u)" == 0 ]] || die "--install-quadlet needs root (sudo)"
  dest=/etc/containers/systemd/lgsm-killingfloor.container
  mkdir -p /etc/containers/systemd
  export DATA_PATH="$DATA"
  render podman/lgsm-killingfloor.container > "$dest"
  systemctl daemon-reload
  say "Installed $dest"
fi

say "Done. Next steps:"
cat <<NEXT
  Docker:  docker compose up -d && docker compose logs -f
  Podman:  sudo ./setup.sh --install-quadlet && sudo systemctl start lgsm-killingfloor
  The first start downloads the game (a few GB). When it is done, run ./setup.sh
  once more and restart the container, so our kfserver.ini and mutators are in place.
NEXT
