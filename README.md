# omarchy-keys-snaps

My Omarchy app keybinds and a better screenshot flow.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/whonoox/omarchy-keys-snaps/main/install.sh | bash
```

Or clone and run `./install.sh`. Re-running updates in place; `./uninstall.sh` removes everything.

The installer:
- installs `omasnap`, `tensaku`, `libnotify`, `wl-clipboard` and `nautilus` if they're missing, and makes Nautilus the default app for opening folders;
- copies `hypr/noox-keys.lua` to `~/.config/hypr/` and adds `require("hypr.noox-keys")` to `bindings.lua` (backing it up first);
- installs `screenshot-notify` to `~/.local/bin/`;
- reloads Hyprland, checks for config errors, and lists apps the keybinds point at that aren't installed.

## Keybinds (Super+Shift + key)

| Key | App | | Key | App |
|---|---|---|---|---|
| `Return` / `Alt+Return` | Default browser / private | | `L` | LibreOffice |
| `B` | Zen Browser | | `D` | Figma |
| `C` | T3 Code | | `R` / `Alt+R` | OBS / Monologue |
| `T` / `Alt+T` | Telegram / btop | | `K` | Kdenlive |
| `G` | Gmail (web app) | | `S` | LocalSend |
| `J` | Jiji (web app) | | `/` | Authenticator |
| `F` / `Alt+F` | Nautilus / Nautilus in the terminal's folder | | `M` / `Alt+M` | Spotify / cliamp |
| `Q` | Omacalc (also the Calculator key) | | | |
| `O` | Obsidian | | `W` | Omawrite |
| `Y` | YouTube (web app) | | `X` | X (web app) |

The `Q`, `M`, `Alt+M`, `O`, `W`, `Y` and `X` keys are copies of Omarchy's own, so they keep working with Omarchy's preinstalled-app bindings turned off. `F` and `Alt+F` open Nautilus because Omarchy's file-manager launchers are hardcoded to Folio. Omarchy's `N` (editor) stays as it is. `A` is left free, and the Grok, HEY, WhatsApp, Google Messages, Google Photos and X Post shortcuts are removed.

## Screenshots

`Print` (or `Super+Ctrl+Alt+C`) opens Omasnap's capture overlay. The shot is copied to the clipboard, saved to `~/Pictures/Screenshots`, and announced in one notification:

- **Edit** opens it in Tensaku (saving overwrites the screenshot)
- **Delete** removes the file (the clipboard copy stays)
- clicking the notification opens the image

The buttons use the freedesktop `action-icons` hint, so notification servers that support it (like [nooxshell](https://github.com/whonoox/nooxshell)) show them as icons; others show text. Omasnap's own "Screenshot saved" toast is silenced by running it with a no-op `omarchy-notification-send` first on `PATH`.
