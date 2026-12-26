-- hl.config({ input = { kb_options = "caps:super" } })

-- Environment
hl.env("HYPRCURSOR_THEME", "HackneyedCursors")
hl.env("HYPRCURSOR_SIZE", "24")

-- Monitors
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "1" })

-- Core Settings
hl.config({
  general = {
    layout = "master",
    gaps_in = 5,
    gaps_out = 20,
    border_size = 2,
    col = {
      active_border = { colors = { "rgba(b16286ff)", "rgba(d79921ff)" }, angle = 60 },
      inactive_border = "rgba(282828ff)",
    },
  },

  decoration = {
    rounding = 10,
    blur = { size = 3, passes = 1, vibrancy = 0.1696 },
    shadow = { range = 4, render_power = 3, color = "rgba(1a1a1aee)" },
  },

  master = {
    drop_at_cursor = true,
    new_status = "slave",
    smart_resizing = false,
  },

  cursor = { no_hardware_cursors = true },
  misc = { disable_hyprland_logo = true, force_default_wallpaper = true },
})

-- Animations
hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "default" })

-- Keybinds
hl.bind("SUPER + M", hl.dsp.exit())
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + G", hl.dsp.group.toggle())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + B", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("foot"))
hl.bind("SUPER + R", hl.dsp.exec_cmd("tofi-drun --drun-launch=true"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("Print", hl.dsp.exec_cmd("screenshot"))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag())
hl.bind("SUPER + mouse:273", hl.dsp.window.resize())

-- Workspaces & Groups
for i = 1, 10 do
  local key = i == 10 and "0" or tostring(i)
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
  hl.bind("SUPER + ALT + " .. key, hl.dsp.group.active({ index = i }))
end

-- Media & Hardware Keybinds
local media_binds = {
  ["XF86AudioPrev"]         = "playerctl previous",
  ["XF86AudioPlay"]         = "playerctl play-pause",
  ["XF86AudioNext"]         = "playerctl next",
  ["XF86AudioRaiseVolume"]  = "volume up",
  ["XF86AudioLowerVolume"]  = "volume down",
  ["XF86AudioMute"]         = "volume mute",
  ["XF86MonBrightnessUp"]   = "xbacklight -inc 5",
  ["XF86MonBrightnessDown"] = "xbacklight -dec 5",
}

for key, cmd in pairs(media_binds) do
  hl.bind(key, hl.dsp.exec_cmd(cmd), { locked = true })
end

-- Window Rules
hl.window_rule({ match = { class = "steam" }, workspace = "3 silent" })
hl.window_rule({ match = { class = "dev.vencord.Vesktop" }, workspace = "4 silent" })
hl.window_rule({ match = { title = "App" }, workspace = "special:scratchpad silent" })
hl.window_rule({ match = { class = "five" }, workspace = "5 silent" })
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Startup
hl.on("hyprland.start", function()
  hl.exec_cmd("pipewire")
  hl.exec_cmd("dunst")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("nextcloud --background")
  hl.exec_cmd("udiskie --no-tray")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("sleep 1 && waybar")

  hl.exec_cmd("foot", { workspace = "1 silent" })
  hl.exec_cmd("librewolf", { workspace = "2 silent" })
  -- hl.exec_cmd("steam", { workspace = "3 silent" })
  hl.exec_cmd("flatpak run dev.vencord.Vesktop", { workspace = "4 silent" })
end)
