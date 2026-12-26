<p align="center"><img src="https://raw.githubusercontent.com/wielorzeczownik/docker-steam-game-idler/main/assets/logo.svg" alt="docker-steam-game-idler logo" height="200"/></p>

<h1 align="center">Steam Game Idler for Docker</h1>

<p align="center">
  <a href="https://github.com/wielorzeczownik/docker-steam-game-idler/actions/workflows/release.yml"><picture><source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/github/actions/workflow/status/wielorzeczownik/docker-steam-game-idler/release.yml?branch=main&style=flat-square&labelColor=2d333b&color=3fb950"/><source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/github/actions/workflow/status/wielorzeczownik/docker-steam-game-idler/release.yml?branch=main&style=flat-square&color=2ea043"/><img src="https://img.shields.io/github/actions/workflow/status/wielorzeczownik/docker-steam-game-idler/release.yml?branch=main&style=flat-square&labelColor=2d333b&color=3fb950" alt="Release"/></picture></a> <a href="https://github.com/wielorzeczownik/docker-steam-game-idler/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/github/v/release/wielorzeczownik/docker-steam-game-idler?style=flat-square&labelColor=2d333b&color=3fb950"/><source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/github/v/release/wielorzeczownik/docker-steam-game-idler?style=flat-square&color=2ea043"/><img src="https://img.shields.io/github/v/release/wielorzeczownik/docker-steam-game-idler?style=flat-square&labelColor=2d333b&color=3fb950" alt="Latest Release"/></picture></a> <a href="https://hub.docker.com/r/wielorzeczownik/steam-game-idler"><picture><source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/docker/pulls/wielorzeczownik/steam-game-idler?style=flat-square&labelColor=2d333b&color=3fb950"/><source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/docker/pulls/wielorzeczownik/steam-game-idler?style=flat-square&color=2ea043"/><img src="https://img.shields.io/docker/pulls/wielorzeczownik/steam-game-idler?style=flat-square&labelColor=2d333b&color=3fb950" alt="Docker Pulls"/></picture></a> <a href="https://github.com/wielorzeczownik/docker-steam-game-idler/blob/main/LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://img.shields.io/badge/License-MIT-3fb950?style=flat-square&labelColor=2d333b"/><source media="(prefers-color-scheme: light)" srcset="https://img.shields.io/badge/License-MIT-2ea043?style=flat-square"/><img src="https://img.shields.io/badge/License-MIT-3fb950?style=flat-square&labelColor=2d333b" alt="License: MIT"/></picture></a>
  <br/>
  <a href="https://store.steampowered.com"><img src="https://img.shields.io/badge/-Steam-000000?style=flat-square&logo=steam" alt="Steam"/></a>
  <a href="https://hub.docker.com/r/wielorzeczownik/steam-game-idler"><img src="https://img.shields.io/badge/docker-2496ed.svg?style=flat-square&logo=docker&logoColor=white" alt="Docker"/></a>
</p>

[Steam Game Idler](https://github.com/zevnda/steam-game-idler) packed into a Docker image, with its window served to your browser. It runs on a server or NAS around the clock, so you don't need a desktop that stays on.

The image unpacks the official Linux release of the app, unchanged, on top of [jlesage/baseimage-gui](https://github.com/jlesage/docker-baseimage-gui), which provides the web viewer.

> [!NOTE]
> This is an unofficial image. It isn't affiliated with or endorsed by zevnda, the author of Steam Game Idler, or by Valve. Steam is a trademark of Valve Corporation.

## Running

### Docker

```bash
docker run -d --name steam-game-idler --restart unless-stopped \
  -p 5800:5800 \
  -v "$PWD/config:/config" \
  wielorzeczownik/steam-game-idler:latest
```

Then open `http://<host>:5800` and sign in to Steam as you would on a desktop.

For Docker Compose, grab [compose.example.yaml](compose.example.yaml), save it as `compose.yaml` and run `docker compose up -d`.

### Tags

| Tag           | Meaning                                            |
| ------------- | -------------------------------------------------- |
| `latest`      | newest stable image                                |
| `<version>`   | a specific image release, e.g. `1.2.0`             |
| `sgi-<x.y.z>` | newest image with that version of Steam Game Idler |

## Configuration

Everything the app saves (the Steam session, settings, logs) lives in `/config`. Keep it on a volume, otherwise you'll sign in again after every update.

The web viewer comes from the base image, so all of its [environment variables](https://github.com/jlesage/docker-baseimage-gui#environment-variables) work. The ones you're most likely to want:

| Variable                      | Required                    | Default   | Meaning                                              |
| ----------------------------- | --------------------------- | --------- | ---------------------------------------------------- |
| `TZ`                          | no                          | `Etc/UTC` | time zone, see the [list][tz]                        |
| `USER_ID` / `GROUP_ID`        | no                          | `1000`    | owner of the files in `/config`                      |
| `WEB_AUTHENTICATION`          | no                          | `0`       | `1` asks for a login before showing the app          |
| `WEB_AUTHENTICATION_USERNAME` | with `WEB_AUTHENTICATION=1` | -         | login for the web viewer                             |
| `WEB_AUTHENTICATION_PASSWORD` | with `WEB_AUTHENTICATION=1` | -         | password for the web viewer                          |
| `DARK_MODE`                   | no                          | `0`       | `1` gives the window frame a dark theme              |
| `DISPLAY_WIDTH` / `_HEIGHT`   | no                          | `1920`    | size of the virtual screen (height defaults to 1080) |
| `KEEP_APP_RUNNING`            | no                          | `1`       | `0` stops the container when the app quits           |
| `NOTIFY`                      | no                          | -         | [Apprise URL](#notifications) for notifications      |

[tz]: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones

> [!WARNING]
> Whoever reaches port 5800 controls your Steam account. Don't expose it to the internet. Keep it on your LAN or behind a VPN, and turn on `WEB_AUTHENTICATION` if others share the network.

### Notifications

Without setup, the app's notifications (such as new free games) go nowhere. Set `NOTIFY` to an [Apprise URL](https://github.com/caronc/apprise/wiki) to get them on Telegram, Discord, ntfy, email and more, for example `NOTIFY=ntfy://ntfy.sh/my-topic`. Separate several URLs with a space.

`WEB_NOTIFICATION=1` shows them in the browser instead, but only while the web viewer is open over HTTPS (`SECURE_CONNECTION=1`). When both are set, `WEB_NOTIFICATION` wins.

### PRO license

Steam Game Idler ties a PRO license key to the machine ID. Each container gets its own ID on first start and keeps it in `/config/machine-id`, so it survives updates. Delete that file and the app sees a new device.

## License

The files in this repository (Dockerfile, scripts, workflows) are under the [MIT License](LICENSE).

Steam Game Idler itself is under the [Elastic License 2.0](https://github.com/zevnda/steam-game-idler/blob/main/LICENSE), and the image ships it unchanged. Its license and third-party notices come with it, in `/usr/lib/Steam Game Idler/` inside the image. In short, it lets you run the image for yourself, but not offer Steam Game Idler to other people as a hosted service, and not work around its license key (PRO) checks. Read the full text before you build anything on top of it.

## Disclaimer

Not official and not affiliated with Steam Game Idler, its author or Valve.

The hourglass in the logo is the `hourglass` icon from [Lucide](https://lucide.dev) by Lucide Icons and Contributors, licensed under the [ISC License](https://lucide.dev/license). It was scaled and recolored.
