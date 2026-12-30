<p align="center"><img src="docs/banner.png" alt="Killing Floor 1 dedicated server" width="100%"></p>

<p align="center"><a href="#english">🇬🇧 English</a> · <a href="#russian">🇷🇺 Русский</a></p>

<p align="center">
  <a href="https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted/releases"><img src="https://img.shields.io/github/v/release/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted?style=flat-square&amp;color=7cc4ff&amp;labelColor=231b4a" alt="Release"></a>
  <a href="https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted/ci.yml?branch=main&amp;label=CI&amp;style=flat-square&amp;labelColor=231b4a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted?style=flat-square&amp;color=a99be0&amp;labelColor=231b4a" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/game-Killing_Floor-8b0000?style=flat-square&amp;labelColor=231b4a" alt="Killing Floor">
  <img src="https://img.shields.io/badge/LinuxGSM-kfserver-c4161d?style=flat-square&amp;labelColor=231b4a" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-compose-2496ED?logo=docker&amp;logoColor=white&amp;style=flat-square&amp;labelColor=231b4a" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892CA0?logo=podman&amp;logoColor=white&amp;style=flat-square&amp;labelColor=231b4a" alt="Podman">
  <img src="https://img.shields.io/badge/mutators-8-b8860b?style=flat-square&amp;labelColor=231b4a" alt="8 mutators">
</p>

<p align="center">
  <img src="docs/badges/health-check.svg" alt="Health check of the game process">
  <img src="docs/badges/auto-update.svg" alt="LinuxGSM updates the game on every start">
  <img src="docs/badges/players.svg" alt="6 players by default">
  <img src="docs/badges/one-env-file.svg" alt="All settings are in one .env file">
  <img src="docs/badges/languages.svg" alt="Documentation in English and Russian">
</p>

<a id="contents"></a>

## 📖 Contents · Содержание

| 🇬🇧 English | 🇷🇺 Русский |
| --- | --- |
| [🧟 Killing Floor 1 dedicated server](#english) | [🧟 Выделенный сервер Killing Floor 1](#russian) |
| [✨ What you get](#en-what-you-get) | [✨ Что внутри](#ru-what-you-get) |
| [🧩 Mutators](#en-mutators) | [🧩 Мутаторы](#ru-mutators) |
| [📦 What you need](#en-what-you-need) | [📦 Что нужно](#ru-what-you-need) |
| [🚀 Quick start with Docker](#en-quick-start-with-docker) | [🚀 Быстрый старт с Docker](#ru-quick-start-with-docker) |
| [🦭 Podman (Quadlet)](#en-podman-quadlet) | [🦭 Podman (Quadlet)](#ru-podman-quadlet) |
| [🧰 Without compose: docker run, podman run](#en-without-compose) | [🧰 Без compose: docker run, podman run](#ru-without-compose) |
| [⚙️ Settings (.env)](#en-settings-env) | [⚙️ Настройки (.env)](#ru-settings-env) |
| [🔄 Updates](#en-updates) | [🔄 Обновления](#ru-updates) |
| [🛟 Backups](#en-backups) | [🛟 Бэкапы](#ru-backups) |
| [🙏 Credits](#en-credits) | [🙏 Благодарности](#ru-credits) |

<a id="english"></a>

# 🧟 Killing Floor 1 dedicated server

A ready Killing Floor 1 server for Linux. It runs in a container with [LinuxGSM](https://linuxgsm.com),
on Docker or Podman.

The config is the one we play on with friends: 6 players, long game, 8 small mutators that add
messages and stats. Copy, fill in `.env`, start.

| | At a glance |
| --- | --- |
| 🎮 Game | Killing Floor 1, normal difficulty, 10 waves, 6 players and 2 spectators by default |
| 🐳 Runs on | LinuxGSM image `gameserver:kf` with Docker compose, `docker run`, `podman run` or Podman Quadlet |
| 🧩 Mods | 8 server mutators: chat messages, damage numbers, boss health and scoreboard |
| ⚙️ You edit | one file, `.env`. `setup.sh` writes three game configs from it |
| 💾 Needs | about 5 GB of disk, 1–2 GB of RAM and a Steam account for the download |

<a id="en-what-you-get"></a>
## ✨ What you get

- 🐳 **Docker and Podman.** `compose.yaml` for Docker, a Quadlet unit for Podman with systemd.
- ⚙️ **One settings file.** Name, passwords, difficulty, length, players and ports live in `.env`.
- 🧩 **Mutator preset.** 8 mutators with their settings, copied into place by `setup.sh`.
- 🏆 **Perks and achievements in mind.** Only small mutators that show messages and stats, nothing that changes weapons or zeds.
- 🔄 **Auto updates.** LinuxGSM updates the game on every start. Podman can also update the image.
- 🩺 **Health check.** The container is marked unhealthy if the game process dies.
- 🔒 **No secrets in git.** `.env` and `data/` are in `.gitignore`.

<p align="center"><img src="docs/how-it-works.png" alt="How it works: setup.sh turns .env, the config templates and the mutators into the data folder, the LinuxGSM container runs the game from it, players connect over UDP 7707; below are the five steps of the first start" width="100%"></p>

<a id="en-mutators"></a>
## 🧩 Mutators

All of them are in [`mutators/`](mutators) together with their `.ini` settings.

<p align="center"><img src="docs/mutators.png" alt="What the mutators show: chat messages about angry zeds, picked up guns, doors, zed kills and the health of the Patriarch, a damage scoreboard after the boss, damage numbers coloured from green to red" width="100%"></p>

<p align="center"><sub>Message templates and colours are the real ones, player names and numbers are examples.</sub></p>

| Mutator | What it does | Author | On Tripwire whitelist |
| --- | --- | --- | --- |
| 💥 KFDamagePopup | Shows the damage numbers when you hit a zed | Marco (port for KF) | not verified |
| 🚪 KFDoorMessagesV3 | Says who hit a welded door with a frag grenade | unknown | not verified ¹ |
| 👻 MutVisibleSpecsX | Spectators and dead players are visible | unknown | not verified |
| ❤️ PatriarchHealth | Posts the Patriarch's health to chat | unknown | not verified |
| 📊 PatriarchScoreboard | After the boss: who dealt how much damage | unknown | not verified |
| 😡 RgMsgMut | Says when a Scrake or Fleshpound gets angry and who did it | unknown | not verified |
| 🔫 WeaponPickupMessage | Says who picked up which gun | unknown | not verified |
| 🔢 ZedKillCount | After each wave: how many zeds of each type the team killed | unknown | not verified |

"Not verified" means we did not find these mutators on an official Tripwire list. KF1 counts
perk progress and achievements only on whitelisted servers. Quick check: play a wave, leave,
join again. If your perk progress stayed, it works.

¹ KFDoorMessagesV3 adds its own frag grenade class. Custom weapons can make a server lose the
whitelist. If perks stop counting, remove it from `MUTATORS` in `.env` first.

<a id="en-what-you-need"></a>
## 📦 What you need

- 🐧 A Linux server with Docker (with the compose plugin) or Podman 5+
- 💾 About 5 GB of free disk and 1–2 GB of RAM
- 🎮 A Steam account. LinuxGSM can't download this server anonymously. Use an account without Steam Guard, or it will ask for a code.
- 🌐 Open UDP ports 7707, 7708, 7717, 20560 and TCP+UDP 28852

<a id="en-quick-start-with-docker"></a>
## 🚀 Quick start with Docker

```bash
git clone https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted.git kf1
cd kf1
cp .env.example .env
nano .env
sudo ./setup.sh
docker compose up -d
docker compose logs -f
```

- In `.env` fill in the Steam login, the server name and the admin password.
- `setup.sh` prepares `./data`.
- `docker compose logs -f` shows the log. The first start downloads the game, wait for it.

When the download is done:

```bash
sudo ./setup.sh
docker compose restart
```

This time `setup.sh` puts our `kfserver.ini` and mutators in place again.

<p align="center"><img src="docs/terminal-setup.svg" alt="Animated terminal: setup.sh --dry-run shows the files and game settings, then setup.sh prepares the data folder and docker compose starts the server" width="100%"></p>

Useful commands:

```bash
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver details
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver console
```

- `details`: status, ports, settings.
- `console`: live console. Leave it with Ctrl+B, then D.

<a id="en-podman-quadlet"></a>
## 🦭 Podman (Quadlet)

```bash
cp .env.example .env && nano .env
sudo ./setup.sh --install-quadlet
sudo systemctl start lgsm-killingfloor
journalctl -u lgsm-killingfloor -f
```

`--install-quadlet` writes `/etc/containers/systemd/lgsm-killingfloor.container` with your ports
and data path. The server starts on boot.

When the download is done, put our `kfserver.ini` and mutators in place again and restart:

```bash
sudo ./setup.sh
sudo systemctl restart lgsm-killingfloor
```

Want to see what will be written first? Run `./setup.sh --dry-run`.

<a id="en-without-compose"></a>
## 🧰 Without compose: docker run, podman run

`podman compose up -d` works with the same `compose.yaml` (Podman needs `podman-compose` or the Docker compose plugin for that).

No compose at all? This is the same container in one command. `.env` and `setup.sh` stay as they are:

```bash
sudo ./setup.sh
set -a; . ./.env; set +a
docker run -d --name lgsm-killingfloor --restart unless-stopped \
  --security-opt seccomp=unconfined \
  -p "$GAME_PORT:$GAME_PORT/udp" -p "$QUERY_PORT:$QUERY_PORT/udp" \
  -p "$GAMESPY_PORT:$GAMESPY_PORT/udp" -p "$STEAM_PORT:$STEAM_PORT/udp" \
  -p "$MASTER_PORT:$MASTER_PORT/tcp" -p "$MASTER_PORT:$MASTER_PORT/udp" \
  -v "$(readlink -m "$DATA_DIR"):/data" \
  --health-cmd "pgrep -f '[u]cc-bin' | xargs -r ps -o stat= -p | grep -qv Z" \
  --health-interval 90s --health-timeout 10s --health-start-period 10m --health-retries 4 \
  --log-opt max-size=2m --log-opt max-file=5 \
  docker.io/gameservermanagers/gameserver:kf
```

- `setup.sh` prepares `./data`, as above.
- `set -a; . ./.env; set +a` loads the same `.env` that compose uses into your shell.

When the download is done, run `sudo ./setup.sh` again and `docker restart lgsm-killingfloor`, as above. Web admin: add `-p "$WEBADMIN_PORT:$WEBADMIN_PORT/tcp"`.

- 🦭 **Podman:** the same command with `sudo podman run`. On SELinux systems (Fedora, RHEL, Rocky) write `/data:Z` instead of `/data`. After a reboot a `podman run` container starts again only with `podman-restart.service` turned on, so for a server the Quadlet unit above is better.
- 📜 Logs: `docker logs -f lgsm-killingfloor`. Stop and remove: `docker rm -f lgsm-killingfloor` (the game stays in `DATA_DIR`). Update the image: `docker pull` the same image, `docker rm -f lgsm-killingfloor` and run the command again.

<a id="en-settings-env"></a>
## ⚙️ Settings (.env)

| Setting | Default | What it means |
| --- | --- | --- |
| 🔑 `STEAM_USER`, `STEAM_PASS` | empty | Steam login for downloading the server |
| 🏷️ `SERVER_NAME` | My Killing Floor Server | Name in the server browser |
| 🏷️ `SERVER_SHORT_NAME` | My KF Server | Short name |
| 💬 `MOTD` | Have fun and stick together! | Message of the day |
| 👤 `ADMIN_NAME`, `ADMIN_EMAIL` | admin, empty | Shown in server info |
| 🔒 `GAME_PASSWORD` | empty | Password to join. Empty = public |
| 🛡️ `ADMIN_PASSWORD` | change-me-please | Admin password. Change it! |
| 💀 `DIFFICULTY` | 2 | 1 Beginner, 2 Normal, 4 Hard, 5 Suicidal, 7 Hell on Earth |
| ⏱️ `GAME_LENGTH` | 2 | 0 Short (4 waves), 1 Medium (7), 2 Long (10) |
| 👥 `MAX_PLAYERS` | 6 | Player slots |
| 👀 `MAX_SPECTATORS` | 2 | Spectator slots |
| 🗺️ `DEFAULT_MAP` | KF-BioticsLab | First map after start |
| 🧩 `MUTATORS` | the 8 above | Comma separated list |
| 🔌 `GAME_PORT` / `QUERY_PORT` | 7707 / 7708 | Query is always game port + 1 |
| 🔌 `GAMESPY_PORT`, `STEAM_PORT`, `MASTER_PORT` | 7717, 20560, 28852 | Server browser and Steam |
| 🌐 `WEBADMIN_ENABLED`, `WEBADMIN_PORT` | False, 8075 | Web admin. To use it, also uncomment its port |
| 📁 `DATA_DIR` | ./data | Where game files and configs live |

<p align="center"><img src="docs/game-settings.png" alt="DIFFICULTY from 1 Beginner to 7 Hell on Earth, the default is 2 Normal; GAME_LENGTH 0, 1 or 2 for 4, 7 or 10 waves, the default is 2 Long" width="100%"></p>

After you change `.env`, run `sudo ./setup.sh` and restart the container.
`setup.sh` rewrites `kfserver.ini` every time, so keep your changes in `.env`
or in `config/kfserver.ini.template`.

Other game settings (waves, starting cash, friendly fire 7%, map list) are in
[`config/kfserver.ini.template`](config/kfserver.ini.template), exactly as on our server.

<a id="en-updates"></a>
## 🔄 Updates

- 🎮 **Game:** LinuxGSM checks for updates on every start. Manual: `docker exec -u linuxgsm lgsm-killingfloor ./kfserver update`
- 🐳 **Image, Docker:** `docker compose pull && docker compose up -d`
- 🦭 **Image, Podman:** `sudo podman auto-update` (rolls back if the new image does not get healthy)

<a id="en-backups"></a>
## 🛟 Backups

KF1 has no world to save. What matters is your `.env` and, if you edited it, `config/kfserver.ini.template`.
Game files can be downloaded again at any time.

For a full copy: `sudo tar czf kf1-backup.tgz .env data/config-lgsm data/serverfiles/System/*.ini`

<a id="en-credits"></a>
## 🙏 Credits

- [LinuxGSM](https://linuxgsm.com) and its [game server images](https://github.com/GameServerManagers/docker-gameserver)
- The authors of the mutators in `mutators/`. They keep all rights to their work
- Killing Floor is made by Tripwire Interactive. This project is not affiliated with them

Our own files are under the [MIT license](LICENSE). Third-party files: [THIRD-PARTY.md](THIRD-PARTY.md).

<p align="right"><a href="#contents">⬆️ Contents</a></p>

---

<a id="russian"></a>

# 🧟 Выделенный сервер Killing Floor 1

Готовый сервер Killing Floor 1 для Linux. Работает в контейнере с [LinuxGSM](https://linuxgsm.com),
на Docker или Podman.

Настройки те же, что на нашем сервере для друзей: 6 игроков, длинная игра, 8 небольших мутаторов
с сообщениями и статистикой. Скопировал, заполнил `.env`, запустил.

| | Коротко |
| --- | --- |
| 🎮 Игра | Killing Floor 1, по умолчанию нормальная сложность, 10 волн, 6 игроков и 2 зрителя |
| 🐳 Где работает | образ LinuxGSM `gameserver:kf`: Docker compose, `docker run`, `podman run` или Podman Quadlet |
| 🧩 Моды | 8 серверных мутаторов: сообщения в чате, цифры урона, здоровье босса и таблица урона |
| ⚙️ Что править | один файл `.env`. Из него `setup.sh` пишет три конфига игры |
| 💾 Что нужно | около 5 ГБ на диске, 1–2 ГБ памяти и аккаунт Steam для скачивания |

<a id="ru-what-you-get"></a>
## ✨ Что внутри

- 🐳 **Docker и Podman.** `compose.yaml` для Docker, юнит Quadlet для Podman с systemd.
- ⚙️ **Один файл настроек.** Название, пароли, сложность, длина игры, игроки и порты лежат в `.env`.
- 🧩 **Набор мутаторов.** 8 мутаторов со своими настройками, `setup.sh` раскладывает их сам.
- 🏆 **С расчётом на перки и достижения.** Только мелкие мутаторы с сообщениями и статистикой. Оружие и зедов они не меняют.
- 🔄 **Автообновление.** LinuxGSM обновляет игру при каждом запуске. Podman умеет обновлять и образ.
- 🩺 **Проверка здоровья.** Если процесс игры упал, контейнер станет unhealthy.
- 🔒 **Секреты не попадают в git.** `.env` и `data/` в `.gitignore`.

<p align="center"><img src="docs/how-it-works.png" alt="Как устроено: setup.sh собирает папку данных из .env, шаблонов конфигов и мутаторов, контейнер LinuxGSM запускает из неё игру, игроки подключаются по UDP 7707; внизу пять шагов первого запуска" width="100%"></p>

<a id="ru-mutators"></a>
## 🧩 Мутаторы

Все лежат в [`mutators/`](mutators) вместе с настройками `.ini`.

<p align="center"><img src="docs/mutators.png" alt="Что показывают мутаторы: сообщения в чате о разозлённых зедах, подобранном оружии, дверях, убитых зедах и здоровье Патриарха, таблица урона после босса, цифры урона от зелёного до красного" width="100%"></p>

<p align="center"><sub>Шаблоны и цвета сообщений настоящие, ники и числа для примера.</sub></p>

| Мутатор | Что делает | Автор | В белом списке Tripwire |
| --- | --- | --- | --- |
| 💥 KFDamagePopup | Показывает цифры урона при попадании по зеду | Marco (порт для KF) | не проверено |
| 🚪 KFDoorMessagesV3 | Пишет, кто попал гранатой в заваренную дверь | неизвестен | не проверено ¹ |
| 👻 MutVisibleSpecsX | Зрители и погибшие игроки видны | неизвестен | не проверено |
| ❤️ PatriarchHealth | Пишет в чат здоровье Патриарха | неизвестен | не проверено |
| 📊 PatriarchScoreboard | После босса: кто сколько урона нанёс | неизвестен | не проверено |
| 😡 RgMsgMut | Пишет, кто разозлил Скрейка или Флешпаунда | неизвестен | не проверено |
| 🔫 WeaponPickupMessage | Пишет, кто какое оружие подобрал | неизвестен | не проверено |
| 🔢 ZedKillCount | После каждой волны: сколько зедов каждого типа убила команда | неизвестен | не проверено |

«Не проверено» значит, что мы не нашли эти мутаторы в официальном списке Tripwire. Перки
и достижения в KF1 засчитываются только на серверах из белого списка. Простая проверка: сыграй
волну, выйди и зайди снова. Если прогресс перка сохранился, всё работает.

¹ KFDoorMessagesV3 добавляет свой класс гранаты. Из-за своего оружия сервер может выпасть
из белого списка. Если перки перестали считаться, сначала убери его из `MUTATORS` в `.env`.

<a id="ru-what-you-need"></a>
## 📦 Что нужно

- 🐧 Linux-сервер с Docker (с плагином compose) или Podman 5+
- 💾 Около 5 ГБ на диске и 1–2 ГБ памяти
- 🎮 Аккаунт Steam. Анонимно LinuxGSM этот сервер не скачает. Лучше аккаунт без Steam Guard, иначе он спросит код.
- 🌐 Открытые порты UDP 7707, 7708, 7717, 20560 и TCP+UDP 28852

<a id="ru-quick-start-with-docker"></a>
## 🚀 Быстрый старт с Docker

```bash
git clone https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted.git kf1
cd kf1
cp .env.example .env
nano .env
sudo ./setup.sh
docker compose up -d
docker compose logs -f
```

- В `.env` впиши логин Steam, название сервера и пароль админа.
- `setup.sh` готовит `./data`.
- `docker compose logs -f` показывает лог. При первом запуске скачивается игра, дождись.

Когда игра скачалась:

```bash
sudo ./setup.sh
docker compose restart
```

Здесь `setup.sh` ещё раз кладёт на место наш `kfserver.ini` и мутаторы.

<p align="center"><img src="docs/terminal-setup.svg" alt="Анимированный терминал: setup.sh --dry-run показывает файлы и настройки игры, потом setup.sh готовит папку данных, а docker compose запускает сервер" width="100%"></p>

Полезные команды:

```bash
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver details
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver console
```

- `details`: состояние, порты, настройки.
- `console`: консоль сервера. Выход: Ctrl+B, потом D.

<a id="ru-podman-quadlet"></a>
## 🦭 Podman (Quadlet)

```bash
cp .env.example .env && nano .env
sudo ./setup.sh --install-quadlet
sudo systemctl start lgsm-killingfloor
journalctl -u lgsm-killingfloor -f
```

`--install-quadlet` создаёт `/etc/containers/systemd/lgsm-killingfloor.container` с твоими портами
и путём к данным. Сервер будет стартовать вместе с системой.

Когда игра скачалась, ещё раз положи наш `kfserver.ini` и мутаторы и перезапусти сервер:

```bash
sudo ./setup.sh
sudo systemctl restart lgsm-killingfloor
```

Хочешь сначала посмотреть, что будет записано? Запусти `./setup.sh --dry-run`.

<a id="ru-without-compose"></a>
## 🧰 Без compose: docker run, podman run

`podman compose up -d` работает с тем же `compose.yaml` (Podman'у для этого нужен `podman-compose` или плагин Docker compose).

Совсем без compose? Это тот же контейнер одной командой. `.env` и `setup.sh` остаются как есть:

```bash
sudo ./setup.sh
set -a; . ./.env; set +a
docker run -d --name lgsm-killingfloor --restart unless-stopped \
  --security-opt seccomp=unconfined \
  -p "$GAME_PORT:$GAME_PORT/udp" -p "$QUERY_PORT:$QUERY_PORT/udp" \
  -p "$GAMESPY_PORT:$GAMESPY_PORT/udp" -p "$STEAM_PORT:$STEAM_PORT/udp" \
  -p "$MASTER_PORT:$MASTER_PORT/tcp" -p "$MASTER_PORT:$MASTER_PORT/udp" \
  -v "$(readlink -m "$DATA_DIR"):/data" \
  --health-cmd "pgrep -f '[u]cc-bin' | xargs -r ps -o stat= -p | grep -qv Z" \
  --health-interval 90s --health-timeout 10s --health-start-period 10m --health-retries 4 \
  --log-opt max-size=2m --log-opt max-file=5 \
  docker.io/gameservermanagers/gameserver:kf
```

- `setup.sh` готовит `./data`, как выше.
- `set -a; . ./.env; set +a` загружает в твою оболочку тот же `.env`, что и для compose.

Когда загрузка закончится, ещё раз `sudo ./setup.sh` и `docker restart lgsm-killingfloor`, как выше. Веб-админка: добавь `-p "$WEBADMIN_PORT:$WEBADMIN_PORT/tcp"`.

- 🦭 **Podman:** та же команда с `sudo podman run`. На системах с SELinux (Fedora, RHEL, Rocky) пиши `/data:Z` вместо `/data`. Контейнер из `podman run` после перезагрузки поднимется сам, только если включён `podman-restart.service`, поэтому для сервера лучше юнит Quadlet выше.
- 📜 Логи: `docker logs -f lgsm-killingfloor`. Остановить и удалить: `docker rm -f lgsm-killingfloor` (игра останется в `DATA_DIR`). Обновить образ: `docker pull` того же образа, `docker rm -f lgsm-killingfloor` и снова команда выше.

<a id="ru-settings-env"></a>
## ⚙️ Настройки (.env)

| Настройка | По умолчанию | Что значит |
| --- | --- | --- |
| 🔑 `STEAM_USER`, `STEAM_PASS` | пусто | Логин Steam для скачивания сервера |
| 🏷️ `SERVER_NAME` | My Killing Floor Server | Название в списке серверов |
| 🏷️ `SERVER_SHORT_NAME` | My KF Server | Короткое название |
| 💬 `MOTD` | Have fun and stick together! | Сообщение дня |
| 👤 `ADMIN_NAME`, `ADMIN_EMAIL` | admin, пусто | Видно в информации о сервере |
| 🔒 `GAME_PASSWORD` | пусто | Пароль для входа. Пусто = открытый сервер |
| 🛡️ `ADMIN_PASSWORD` | change-me-please | Пароль админа. Обязательно смени! |
| 💀 `DIFFICULTY` | 2 | 1 Новичок, 2 Нормально, 4 Сложно, 5 Самоубийство, 7 Ад на земле |
| ⏱️ `GAME_LENGTH` | 2 | 0 Короткая (4 волны), 1 Средняя (7), 2 Длинная (10) |
| 👥 `MAX_PLAYERS` | 6 | Слоты игроков |
| 👀 `MAX_SPECTATORS` | 2 | Слоты зрителей |
| 🗺️ `DEFAULT_MAP` | KF-BioticsLab | Первая карта после запуска |
| 🧩 `MUTATORS` | 8 мутаторов выше | Список через запятую |
| 🔌 `GAME_PORT` / `QUERY_PORT` | 7707 / 7708 | Порт запросов всегда = игровой + 1 |
| 🔌 `GAMESPY_PORT`, `STEAM_PORT`, `MASTER_PORT` | 7717, 20560, 28852 | Список серверов и Steam |
| 🌐 `WEBADMIN_ENABLED`, `WEBADMIN_PORT` | False, 8075 | Веб-админка. Чтобы включить, раскомментируй и её порт |
| 📁 `DATA_DIR` | ./data | Где лежат файлы игры и конфиги |

<p align="center"><img src="docs/game-settings.png" alt="DIFFICULTY от 1 (новичок) до 7 (ад на земле), по умолчанию 2; GAME_LENGTH 0, 1 или 2: 4, 7 или 10 волн, по умолчанию 2" width="100%"></p>

После правки `.env` запусти `sudo ./setup.sh` и перезапусти контейнер.
`setup.sh` каждый раз перезаписывает `kfserver.ini`, поэтому свои изменения держи в `.env`
или в `config/kfserver.ini.template`.

Остальные настройки игры (волны, стартовые деньги, урон по своим 7%, список карт) лежат в
[`config/kfserver.ini.template`](config/kfserver.ini.template), ровно как на нашем сервере.

<a id="ru-updates"></a>
## 🔄 Обновления

- 🎮 **Игра:** LinuxGSM проверяет обновления при каждом запуске. Вручную: `docker exec -u linuxgsm lgsm-killingfloor ./kfserver update`
- 🐳 **Образ, Docker:** `docker compose pull && docker compose up -d`
- 🦭 **Образ, Podman:** `sudo podman auto-update` (откатит, если новый образ не станет healthy)

<a id="ru-backups"></a>
## 🛟 Бэкапы

Мира в KF1 нет. Важны только твой `.env` и, если правил, `config/kfserver.ini.template`.
Файлы игры всегда можно скачать заново.

Полная копия: `sudo tar czf kf1-backup.tgz .env data/config-lgsm data/serverfiles/System/*.ini`

<a id="ru-credits"></a>
## 🙏 Благодарности

- [LinuxGSM](https://linuxgsm.com) и его [образы игровых серверов](https://github.com/GameServerManagers/docker-gameserver)
- Авторы мутаторов из `mutators/`. Все права на их работу остаются за ними
- Killing Floor создан Tripwire Interactive. Проект с ними не связан

Наши собственные файлы под [лицензией MIT](LICENSE). Сторонние файлы: [THIRD-PARTY.md](THIRD-PARTY.md).

<p align="right"><a href="#contents">⬆️ К содержанию</a></p>
