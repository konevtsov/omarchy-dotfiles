-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

o.bind("SUPER + SHIFT + T", "Telegram", { launch = "telegram-desktop" })
hl.unbind("SUPER + SHIFT + V")

-- Mark quick input and global task stop.
local mark = o.shell_quote(os.getenv("HOME") .. "/.local/bin/mark")
o.rebind("SUPER + grave", "Mark quick input", mark .. " quick")
hl.unbind("SUPER + SHIFT + grave")
o.bind("SUPER + CTRL + Escape", "Stop Mark", mark .. " stop")

-- Replace the default ChatGPT web app binding with the Codex CLI.
hl.unbind("SUPER + SHIFT + A")
o.bind("SUPER + SHIFT + A", "Codex", { tui = "codex" })

-- Restore Omarchy's reliable fullscreen dispatcher for the focused window.
hl.unbind("SUPER + F")
o.bind("SUPER + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Lock the session with Super + left Alt + L instead of the default
-- Super + Ctrl + L binding.
hl.unbind("SUPER + CTRL + L")
o.bind("SUPER + ALT + L", "Lock system", "omarchy-system-lock")

-- Google web apps.
hl.unbind("SUPER + SHIFT + C")
o.bind("SUPER + SHIFT + C", "Google Calendar", { webapp = "https://calendar.google.com/calendar/u/0/r" })

o.rebind("SUPER + SHIFT + G", "Gmail", { webapp = "https://mail.google.com/mail/u/0/#inbox" })
o.rebind("SUPER + SHIFT + E", "Visual Studio Code", { launch = "code" })

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

