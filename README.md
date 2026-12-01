# omarchy-keys-snaps

My Omarchy app keybinds and a better screenshot flow.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/whonoox/omarchy-keys-snaps/main/install.sh | bash
```

Or clone and run `./install.sh`. Re-running updates in place; `./uninstall.sh` removes everything.

The installer:
- installs `omasnap`, `tensaku`, `libnotify` and `wl-clipboard` if they're missing;
- copies `hypr/nuux-keys.lua` to `~/.config/hypr/` and adds `require("hypr.nuux-keys")` to `bindings.lua` (backing it up first);
- installs `screenshot-notify` to `~/.local/bin/`;
- reloads Hyprland, checks for config errors, and lists apps the keybinds point at that aren't installed.

## Keybinds (Super+Shift + key)

| Key | App | | Key | App |
|---|---|---|---|---|
| `Return` / `Alt+Return` | Default browser / private | | `L` | LibreOffice |
| `B` | Zen Browser | | `D` | Figma |
| `A` | Antigravity IDE | | `R` / `Alt+R` | OBS / Monologue |
| `I` | Claude | | `K` | Kdenlive |
| `C` | T3 Code | | `S` | LocalSend |
| `T` / `Alt+T` | Telegram / btop | | `/` | Authenticator |
| `G` | Gmail (web app) | | `J` | Jiji (web app) |

Omarchy's defaults stay for `F` (files), `N` (editor), `Q` (calculator), `M` (Spotify), `O` (Obsidian), `W` (Omawrite), `Y` (YouTube) and `X`. The Grok, HEY, WhatsApp, Google Messages and Google Photos shortcuts are removed.

## Screenshots

`Print` (or `Super+Ctrl+Alt+C`) opens Omasnap's capture overlay. The shot is copied to the clipboard, saved to `~/Pictures/Screenshots`, and announced in one notification:

- **Edit** opens it in Tensaku (saving overwrites the screenshot)
- **Delete** removes the file (the clipboard copy stays)
- clicking the notification opens the image

The buttons use the freedesktop `action-icons` hint, so notification servers that support it (like [nooxshell](https://github.com/whonoox/nooxshell)) show them as icons; others show text. Omasnap's own "Screenshot saved" toast is silenced by running it with a no-op `omarchy-notification-send` first on `PATH`.
