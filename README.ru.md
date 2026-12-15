<p align="center"><img src="docs/banner.png" alt="Выделенный сервер Killing Floor 1" width="100%"></p>

<p align="center"><a href="README.md">English</a> · <b>Русский</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/LinuxGSM-kfserver-c4161d" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-compose-2496ED?logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892CA0?logo=podman&logoColor=white" alt="Podman">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT">
</p>

# 🧟 Выделенный сервер Killing Floor 1

Готовый сервер Killing Floor 1 для Linux. Работает в контейнере с [LinuxGSM](https://linuxgsm.com),
на Docker или Podman.

Настройки те же, что на нашем сервере для друзей: 6 игроков, длинная игра, 8 небольших мутаторов
с сообщениями и статистикой. Скопировал, заполнил `.env`, запустил.

## ✨ Что внутри

- 🐳 **Docker и Podman.** `compose.yaml` для Docker, юнит Quadlet для Podman с systemd.
- ⚙️ **Один файл настроек.** Название, пароли, сложность, длина игры, игроки и порты лежат в `.env`.
- 🧩 **Набор мутаторов.** 8 мутаторов со своими настройками, `setup.sh` раскладывает их сам.
- 🏆 **С расчётом на перки и достижения.** Только мелкие мутаторы с сообщениями и статистикой. Оружие и зедов они не меняют.
- 🔄 **Автообновление.** LinuxGSM обновляет игру при каждом запуске. Podman умеет обновлять и образ.
- 🩺 **Проверка здоровья.** Если процесс игры упал, контейнер станет unhealthy.
- 🔒 **Секреты не попадают в git.** `.env` и `data/` в `.gitignore`.

## 🧩 Мутаторы

Все лежат в [`mutators/`](mutators) вместе с настройками `.ini`.

| Мутатор | Что делает | Автор | В белом списке Tripwire |
| --- | --- | --- | --- |
| 💥 KFDamagePopup | Показывает цифры урона при попадании по зеду | Marco (порт для KF) | не проверено |
| 🚪 KFDoorMessagesV3 | Пишет, кто попал гранатой в заваренную дверь | неизвестен | не проверено ¹ |
| 👻 MutVisibleSpecsX | Зрители и погибшие игроки видны | неизвестен | не проверено |
| ❤️ PatriarchHealth | Пишет в чат здоровье Патриарха | неизвестен | не проверено |
| 📊 PatriarchScoreboard | После босса: кто сколько урона нанёс | неизвестен | не проверено |
| 😡 RgMsgMut | Пишет, кто разозлил Скрейка или Флешпаунда | неизвестен | не проверено |
| 🔫 WeaponPickupMessage | Пишет, кто какое оружие подобрал | неизвестен | не проверено |
| 🔢 ZedKillCount | После каждой волны: сколько зедов убил каждый | неизвестен | не проверено |

«Не проверено» значит, что мы не нашли эти мутаторы в официальном списке Tripwire. Перки
и достижения в KF1 засчитываются только на серверах из белого списка. Простая проверка: сыграй
волну, выйди и зайди снова. Если прогресс перка сохранился, всё работает.

¹ KFDoorMessagesV3 добавляет свой класс гранаты. Из-за своего оружия сервер может выпасть
из белого списка. Если перки перестали считаться, сначала убери его из `MUTATORS` в `.env`.

## 📦 Что нужно

- 🐧 Linux-сервер с Docker (с плагином compose) или Podman 5+
- 💾 Около 5 ГБ на диске и 1–2 ГБ памяти
- 🎮 Аккаунт Steam. Анонимно LinuxGSM этот сервер не скачает. Лучше аккаунт без Steam Guard, иначе он спросит код.
- 🌐 Открытые порты UDP 7707, 7708, 7717, 20560 и TCP+UDP 28852

## 🚀 Быстрый старт с Docker

```bash
git clone https://github.com/play4cake/lgsm-killingfloor1-dedicated-achievements-whitelisted.git kf1
cd kf1
cp .env.example .env
nano .env                 # логин Steam, название сервера, пароль админа
sudo ./setup.sh           # готовит ./data
docker compose up -d
docker compose logs -f    # при первом запуске скачивается игра, дождись
```

Когда игра скачалась:

```bash
sudo ./setup.sh           # ещё раз кладёт наш kfserver.ini и мутаторы
docker compose restart
```

Полезные команды:

```bash
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver details   # состояние, порты, настройки
docker exec -it -u linuxgsm lgsm-killingfloor ./kfserver console   # консоль (выход: Ctrl+B, потом D)
```

## 🦭 Podman (Quadlet)

```bash
cp .env.example .env && nano .env
sudo ./setup.sh --install-quadlet
sudo systemctl start lgsm-killingfloor
journalctl -u lgsm-killingfloor -f
```

`--install-quadlet` создаёт `/etc/containers/systemd/lgsm-killingfloor.container` с твоими портами
и путём к данным. Сервер будет стартовать вместе с системой.

Хочешь сначала посмотреть, что будет записано? Запусти `./setup.sh --dry-run`.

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

После правки `.env` запусти `sudo ./setup.sh` и перезапусти контейнер.
`setup.sh` каждый раз перезаписывает `kfserver.ini`, поэтому свои изменения держи в `.env`
или в `config/kfserver.ini.template`.

Остальные настройки игры (волны, стартовые деньги, урон по своим 7%, список карт) лежат в
[`config/kfserver.ini.template`](config/kfserver.ini.template), ровно как на нашем сервере.

## 🔄 Обновления

- 🎮 **Игра:** LinuxGSM проверяет обновления при каждом запуске. Вручную: `docker exec -u linuxgsm lgsm-killingfloor ./kfserver update`
- 🐳 **Образ, Docker:** `docker compose pull && docker compose up -d`
- 🦭 **Образ, Podman:** `sudo podman auto-update` (откатит, если новый образ не станет healthy)

## 🛟 Бэкапы

Мира в KF1 нет. Важны только твой `.env` и, если правил, `config/kfserver.ini.template`.
Файлы игры всегда можно скачать заново.

Полная копия: `sudo tar czf kf1-backup.tgz .env data/config-lgsm data/serverfiles/System/*.ini`

## 🙏 Благодарности

- [LinuxGSM](https://linuxgsm.com) и его [образы игровых серверов](https://github.com/GameServerManagers/docker-gameserver)
- Авторы мутаторов из `mutators/`. Все права на их работу остаются за ними
- Killing Floor создан Tripwire Interactive. Проект с ними не связан
