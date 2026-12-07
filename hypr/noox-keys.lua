-- Personal app shortcuts and screenshot keys (from github.com/whonoox/omarchy-keys-snaps).
-- Loaded from ~/.config/hypr/bindings.lua with: require("hypr.noox-keys")
-- Keys whose app isn't installed do nothing when pressed.

local home = os.getenv("HOME") or ""

-- ─── App shortcuts (Super+Shift+key) ─────────────────────────────────────────
-- Browsers: default browser (Helium) on Return, Zen on B.
hl.unbind("SUPER + SHIFT + ALT + B") -- was: Browser (private), now on Alt+Return
o.rebind("SUPER + SHIFT + ALT + RETURN", "Browser (private)", { omarchy = "browser --private" })
o.rebind("SUPER + SHIFT + B", "Zen Browser", { launch = home .. "/.local/opt/zen-browser/zen" })

-- Dev
o.rebind("SUPER + SHIFT + C", "T3 Code", { launch = "t3code", focus = "^com\\.t3tools\\.T3Code$" }) -- was: HEY Calendar
hl.unbind("SUPER + SHIFT + A") -- free (was: ChatGPT)

-- Chat & mail
o.rebind("SUPER + SHIFT + T", "Telegram", { launch = "Telegram", focus = "^org\\.telegram\\.desktop$" }) -- was: Activity (btop)
o.rebind("SUPER + SHIFT + ALT + T", "Activity", { tui = "btop" })
o.rebind("SUPER + SHIFT + G", "Gmail", { webapp = "https://mail.google.com/", focus = true }) -- was: Signal
o.rebind("SUPER + SHIFT + J", "Jiji", { webapp = "https://jiji.com.et/profile-messages", focus = true })

-- Docs & design
o.rebind("SUPER + SHIFT + L", "LibreOffice", { launch = "libreoffice" })
o.rebind("SUPER + SHIFT + D", "Figma", { launch = "figma-linux-next" }) -- was: Docker (lazydocker)

-- Media & utilities
o.rebind("SUPER + SHIFT + R", "OBS Studio", { launch = "obs" })
o.rebind("SUPER + SHIFT + ALT + R", "Monologue", { launch = "monologue" })
o.rebind("SUPER + SHIFT + K", "Kdenlive", { launch = "kdenlive" })
o.rebind("SUPER + SHIFT + S", "LocalSend", { launch = "localsend" })          -- was: Google Maps
o.rebind("SUPER + SHIFT + SLASH", "Authenticator", { launch = "authenticator" }) -- was: 1Password

-- Files: Nautilus instead of Omarchy's Folio (omarchy-launch-files hardcodes folio).
o.rebind("SUPER + SHIFT + F", "File manager", { launch = "nautilus --new-window" })
o.rebind("SUPER + ALT + SHIFT + F", "File manager (cwd)", 'uwsm-app -- nautilus --new-window "$(omarchy-cmd-terminal-cwd)"')

-- ─── Omarchy preinstalled-app keys worth keeping ─────────────────────────────
-- Copied from $OMARCHY_PATH/default/hypr/bindings/applications.lua and
-- regions/global.lua so they survive turning Omarchy's preinstalled-app
-- bindings off (~/.local/state/omarchy/preinstalls-removed).
o.rebind("SUPER + SHIFT + Q", "Calculator", "omacalc")
o.rebind("XF86Calculator", "Calculator", "omacalc")
o.rebind("SUPER + SHIFT + M", "Music", { omarchy = "spotify" })
o.rebind("SUPER + SHIFT + ALT + M", "Music TUI", { tui = "cliamp", focus = true })
o.rebind("SUPER + SHIFT + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
o.rebind("SUPER + SHIFT + W", "Omawrite", { launch = "omawrite" })
o.rebind("SUPER + SHIFT + Y", "YouTube", { webapp = "https://youtube.com/" })
o.rebind("SUPER + SHIFT + X", "X", { webapp = "https://x.com/" })
hl.unbind("SUPER + SHIFT + ALT + X") -- X Post (unused)

-- ─── Screenshots ─────────────────────────────────────────────────────────────
-- Omasnap capture → copied + saved → notification with Edit (Tensaku) / Delete.
o.rebind("PRINT", "Screenshot", home .. "/.local/bin/screenshot-notify")
o.rebind("SUPER + CTRL + ALT + C", "Screenshot", home .. "/.local/bin/screenshot-notify")

-- ─── Unused Omarchy web-app shortcuts ────────────────────────────────────────
hl.unbind("SUPER + SHIFT + ALT + A")  -- Grok
hl.unbind("SUPER + SHIFT + E")        -- HEY Email
hl.unbind("SUPER + SHIFT + ALT + E")  -- HEY new email
hl.unbind("SUPER + SHIFT + ALT + G")  -- WhatsApp
hl.unbind("SUPER + SHIFT + CTRL + G") -- Google Messages
hl.unbind("SUPER + SHIFT + P")        -- Google Photos
