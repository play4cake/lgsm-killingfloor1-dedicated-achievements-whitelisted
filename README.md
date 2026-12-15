<p align="center"><img src="docs/banner.png" alt="Killing Floor 1 dedicated server" width="100%"></p>

<p align="center"><b>English</b> · <a href="README.ru.md">Русский</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/LinuxGSM-kfserver-c4161d" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-compose-2496ED?logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892CA0?logo=podman&logoColor=white" alt="Podman">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT">
</p>

# 🧟 Killing Floor 1 dedicated server

A ready Killing Floor 1 server for Linux. It runs in a container with [LinuxGSM](https://linuxgsm.com),
on Docker or Podman.

The config is the one we play on with friends: 6 players, long game, 8 small mutators that add
messages and stats. Copy, fill in `.env`, start.

## ✨ What you get

- 🐳 **Docker and Podman.** `compose.yaml` for Docker, a Quadlet unit for Podman with systemd.
- ⚙️ **One settings file.** Name, passwords, difficulty, length, players and ports live in `.env`.
- 🧩 **Mutator preset.** 8 mutators with their settings, copied into place by `setup.sh`.
- 🏆 **Perks and achievements in mind.** Only small mutators that show messages and stats, nothing that changes weapons or zeds.
- 🔄 **Auto updates.** LinuxGSM updates the game on every start. Podman can also update the image.
- 🩺 **Health check.** The container is marked unhealthy if the game process dies.
- 🔒 **No secrets in git.** `.env` and `data/` are in `.gitignore`.

## 🧩 Mutators

All of them are in [`mutators/`](mutators) together with their `.ini` settings.

| Mutator | What it does | Author | On Tripwire whitelist |
| --- | --- | --- | --- |
| 💥 KFDamagePopup | Shows the damage numbers when you hit a zed | Marco (port for KF) | not verified |
| 🚪 KFDoorMessagesV3 | Says who hit a welded door with a frag grenade | unknown | not verified ¹ |
| 👻 MutVisibleSpecsX | Spectators and dead players are visible | unknown | not verified |
| ❤️ PatriarchHealth | Posts the Patriarch's health to chat | unknown | not verified |
| 📊 PatriarchScoreboard | After the boss: who dealt how much damage | unknown | not verified |
| 😡 RgMsgMut | Says when a Scrake or Fleshpound gets angry and who did it | unknown | not verified |
| 🔫 WeaponPickupMessage | Says who picked up which gun | unknown | not verified |
| 🔢 ZedKillCount | After each wave: how many zeds each player killed | unknown | not verified |

"Not verified" means we did not find these mutators on an official Tripwire list. KF1 counts
perk progress and achievements only on whitelisted servers. Quick check: play a wave, leave,
join again. If your perk progress stayed, it works.

¹ KFDoorMessagesV3 adds its own frag grenade class. Custom weapons can make a server lose the
whitelist. If perks stop counting, remove it from `MUTATORS` in `.env` first.

## 📦 What you need

- 🐧 A Linux server with Docker (with the compose plugin) or Podman 5+
- 💾 About 5 GB of free disk and 1–2 GB of RAM
- 🎮 A Steam account. LinuxGSM can't download this server anonymously. Use an account without Steam Guard, or it will ask for a code.
- 🌐 Open UDP ports 7707, 7708, 7717, 20560 and TCP+UDP 28852

## 🚀 Quick start with Docker

```bash
git clone https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted.git kf1
cd kf1
cp .env.example .env
nano .env                 # Steam login, server name, admin password
sudo ./setup.sh           # prepares ./data
docker compose up -d
docker compose logs -f    # the first start downloads the game, wait for it
```

When the download is done:

```bash
sudo ./setup.sh           # puts our kfserver.ini and mutators in place again
docker compose restart
```

Useful commands:

```bash
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver details   # status, ports, settings
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver console   # live console (Ctrl+B, D to leave)
```

## 🦭 Podman (Quadlet)

```bash
cp .env.example .env && nano .env
sudo ./setup.sh --install-quadlet
sudo systemctl start lgsm-killingfloor
journalctl -u lgsm-killingfloor -f
```

`--install-quadlet` writes `/etc/containers/systemd/lgsm-killingfloor.container` with your ports
and data path. The server starts on boot.

Want to see what will be written first? Run `./setup.sh --dry-run`.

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

After you change `.env`, run `sudo ./setup.sh` and restart the container.
`setup.sh` rewrites `kfserver.ini` every time, so keep your changes in `.env`
or in `config/kfserver.ini.template`.

Other game settings (waves, starting cash, friendly fire 7%, map list) are in
[`config/kfserver.ini.template`](config/kfserver.ini.template), exactly as on our server.

## 🔄 Updates

- 🎮 **Game:** LinuxGSM checks for updates on every start. Manual: `docker exec -u linuxgsm lgsm-killingfloor ./kfserver update`
- 🐳 **Image, Docker:** `docker compose pull && docker compose up -d`
- 🦭 **Image, Podman:** `sudo podman auto-update` (rolls back if the new image does not get healthy)

## 🛟 Backups

KF1 has no world to save. What matters is your `.env` and, if you edited it, `config/kfserver.ini.template`.
Game files can be downloaded again at any time.

For a full copy: `sudo tar czf kf1-backup.tgz .env data/config-lgsm data/serverfiles/System/*.ini`

## 🙏 Credits

- [LinuxGSM](https://linuxgsm.com) and its [game server images](https://github.com/GameServerManagers/docker-gameserver)
- The authors of the mutators in `mutators/`. They keep all rights to their work
- Killing Floor is made by Tripwire Interactive. This project is not affiliated with them
