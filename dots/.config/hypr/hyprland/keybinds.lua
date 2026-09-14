require("hyprland.lib")
require("hyprland.variables")
if is_file_exists(HOME .. "/.config/hypr/custom/variables.lua") then
  require("custom.variables")
end

local qsScripts = "$HOME/.config/quickshell/$qsConfig/scripts"
local hyprScripts = "$HOME/.config/hypr/hyprland/scripts"
local qsIpcCall = "qs -c $qsConfig ipc call"
local qsIsAlive = qsIpcCall .. " TEST_ALIVE"

hl.bind(launchMod .. "Space", hl.dsp.global("quickshell:searchToggleRelease"), { description = "Shell: Toggle search" })
hl.bind(launchMod .. "Space", hl.dsp.exec_cmd(qsIsAlive .. " || pkill fuzzel || fuzzel"))

hl.bind(focusMod, hl.dsp.global("quickshell:workspaceNumber"), { ignore_mods = true, transparent = true })
hl.bind(focusMod, hl.dsp.global("quickshell:workspaceNumber"),
  { ignore_mods = true, transparent = true, release = true })
hl.bind(launchMod .. "Tab", hl.dsp.global("quickshell:overviewWorkspacesToggle"),
  { description = "Shell: Toggle overview" })
hl.bind(focusMod .. "V", hl.dsp.global("quickshell:overviewClipboardToggle"))
hl.bind(launchMod .. "Period", hl.dsp.global("quickshell:overviewEmojiToggle"))
hl.bind(launchMod .. "A", hl.dsp.global("quickshell:sidebarLeftToggle"), { description = "Shell: Toggle left sidebar" })
hl.bind(ctrlMod .. "A", hl.dsp.global("quickshell:sidebarLeftToggleDetach"))
hl.bind(launchMod .. "ALT + A", hl.dsp.global("quickshell:sidebarRightToggle"),
  { description = "Shell: Toggle right sidebar" })
hl.bind(launchMod .. "Slash", hl.dsp.global("quickshell:cheatsheetToggle"), { description = "Shell: Toggle cheatsheet" })
hl.bind(launchMod .. "K", hl.dsp.global("quickshell:oskToggle"), { description = "Shell: Toggle on-screen keyboard" })
hl.bind(launchMod .. "M", hl.dsp.global("quickshell:mediaControlsToggle"),
  { description = "Shell: Toggle media controls" })
hl.bind(launchMod .. "G", hl.dsp.global("quickshell:overlayToggle"), { description = "Shell: Toggle widget overlay" })
hl.bind(launchMod .. "L", hl.dsp.global("quickshell:sessionToggle"), { description = "Shell: Toggle session menu" })
hl.bind(launchMod .. "J", hl.dsp.global("quickshell:barToggle"), { description = "Shell: Toggle bar" })
hl.bind(launchMod .. "L", hl.dsp.exec_cmd(qsIsAlive .. " || pkill wlogout || wlogout -p layer-shell"))
hl.bind(killMod .. "ALT + Slash", hl.dsp.exec_cmd("qs -p $HOME/.config/quickshell/$qsConfig/welcome.qml"))

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(qsIpcCall .. " brightness increment || brightnessctl s 5%+"),
  { locked = true, repeating = true, description = "Screen: Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(qsIpcCall .. " brightness decrement || brightnessctl s 5%-"),
  { locked = true, repeating = true, description = "Screen: Brightness down" })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ -l 1.5"),
  { locked = true, repeating = true, description = "Media: Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),
  { locked = true, repeating = true, description = "Media: Volume down" })

hl.bind(ctrlMod .. "T", hl.dsp.global("quickshell:wallpaperSelectorToggle"),
  { description = "Shell: Change wallpaper" })
hl.bind(ctrlMod .. "ALT + T", hl.dsp.global("quickshell:wallpaperSelectorRandom"),
  { description = "Shell: Random wallpaper" })
hl.bind(ctrlMod .. "T", hl.dsp.exec_cmd(qsIsAlive .. " || " .. qsScripts .. "/colors/switchwall.sh"))
hl.bind(ctrlMod .. "R", hl.dsp.exec_cmd("killall ydotool qs quickshell; qs -c $qsConfig &"),
  { description = "Shell: Restart widgets" })

--##! Utilities
--# Screenshot, Record, OCR, Color picker, Clipboard history
hl.bind(focusMod .. "V", hl.dsp.exec_cmd(
    qsIsAlive .. " || pkill fuzzel || cliphist list | fuzzel --match-mode fzf --dmenu | cliphist decode | wl-copy"),
  { description = "Utilities: Clipboard history >> clipboard" })
hl.bind(launchMod .. "Period", hl.dsp.exec_cmd(
    qsIsAlive .. " || pkill fuzzel || " .. hyprScripts .. "/fuzzel-emoji.sh copy"),
  { description = "Utilities: Emoji >> clipboard" })
hl.bind(launchMod .. "2", hl.dsp.global("quickshell:regionScreenshot"), { description = "Utilities: Screen snip" })
hl.bind(launchMod .. "2",
  hl.dsp.exec_cmd(qsIsAlive .. " || pidof slurp || hyprshot --freeze --clipboard-only --mode region --silent"))
hl.bind(launchMod .. "5", hl.dsp.global("quickshell:regionSearch"), { description = "Utilities: Google Lens" })
hl.bind(launchMod .. "5", hl.dsp.exec_cmd(qsIsAlive .. " || pidof slurp || " .. hyprScripts .. "/snip_to_search.sh"))
--# OCR
hl.bind(launchMod .. "3", hl.dsp.global("quickshell:regionOcr"),
  { description = "Utilities: Character recognition >> clipboard" })
hl.bind(launchMod .. "4", hl.dsp.global("quickshell:screenTranslate"),
  { description = "Utilities: Translate screen content" })
hl.bind(launchMod .. "3", hl.dsp.exec_cmd(
  qsIsAlive ..
  " || pidof slurp || grim -g \"$(slurp $SLURP_ARGS)\" \"/tmp/ocr_image.png\" && tesseract \"/tmp/ocr_image.png\" stdout -l $(tesseract --list-langs | awk 'NR>1{print $1}' | tr '\\\\n' '+' | sed 's/\\\\+$/\\\\n/') | wl-copy && rm \"/tmp/ocr_image.png\""
))
--# Color picker
hl.bind(launchMod .. "C", hl.dsp.exec_cmd("hyprpicker -a"),
  { description = "Utilities: Pick color #RRGGBB >> clipboard" })
--# Recording stuff
hl.bind(launchMod .. "R", hl.dsp.global("quickshell:regionRecord"),
  { description = "Utilities: Record region (no sound)" })
hl.bind(launchMod .. "R", hl.dsp.exec_cmd(qsIsAlive .. " || " .. qsScripts .. "/videos/record.sh"))
hl.bind(launchMod .. "ALT + R", hl.dsp.exec_cmd(qsScripts .. "/videos/record.sh --fullscreen --sound"),
  { description = "Utilities: Record screen (with sound)" })
--# Fullscreen screenshot
local grimhyprctl = "grim -o \"$(hyprctl activeworkspace -j | jq -r '.monitor')\""
hl.bind(launchMod .. "1", hl.dsp.exec_cmd(grimhyprctl .. " - | wl-copy"),
  { description = "Utilities: Screenshot >> clipboard" })
hl.bind(launchMod .. "ALT + 1", hl.dsp.exec_cmd(
  "mkdir -p $(xdg-user-dir PICTURES)/Screenshots && " ..
  grimhyprctl .. " $(xdg-user-dir PICTURES)/Screenshots/Screenshot_\"$(date '+%Y-%m-%d_%H.%M.%S')\".png"
), { non_consuming = true, description = "Utilities: Screenshot >> clipboard & file" })
hl.bind(launchMod .. "ALT + 1", hl.dsp.exec_cmd(grimhyprctl .. " - | wl-copy"), { non_consuming = true })
--# AI
hl.bind(launchMod .. "ALT + 3", hl.dsp.exec_cmd(hyprScripts .. "/ai/primary-buffer-query.sh"),
  { description = "Utilities: Generate AI summary for selected text" })
-- (requires a running ollama model)

--##! Screen
--# Zoom
local function zoomfunction(value)
  local zoomvalue = hl.get_config("cursor:zoom_factor")
  if (zoomvalue + value) > 3.0 then
    hl.config({ cursor = { zoom_factor = 3.0 } })
  elseif (zoomvalue + value) < 1.0 then
    hl.config({ cursor = { zoom_factor = 1.0 } })
  else
    hl.config({ cursor = { zoom_factor = zoomvalue + value } })
  end
end
hl.bind(ctrlMod .. "Minus", function() zoomfunction(-0.3) end, { repeating = true, description = "Screen: Zoom out" })
hl.bind(ctrlMod .. "Equal", function() zoomfunction(0.3) end, { repeating = true, description = "Screen: Zoom in" })

--# Zoom with keypad
hl.bind(ctrlMod .. "code:82", function() zoomfunction(-0.3) end, { repeating = true })
hl.bind(ctrlMod .. "code:86", function() zoomfunction(0.3) end, { repeating = true })

--##! Media
local mediaNextCommand =
"playerctl next || playerctl position `bc <<< \"100 * $(playerctl metadata mpris:length) / 1000000 / 100\"`"
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(mediaNextCommand), { locked = true, description = "Media: Next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Media: Previous track" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"),
  { locked = true, description = "Media: Play/pause media" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"),
  { locked = true, description = "Media: Toggle mute" })
hl.bind(focusMod .. "M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"), { locked = true })
hl.bind("ALT + XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"),
  { locked = true, description = "Media: Toggle mic" })
hl.bind(focusMod .. "ALT + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle"), { locked = true })

--#!
--##! Window
--# Focusing
hl.bind(focusMod .. "mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Window: Move" })
hl.bind(focusMod .. "mouse:274", hl.dsp.window.drag(), { mouse = true })
hl.bind(ctrlMod .. "mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Window: Resize" })
--#/# bind = SUPER + hjkl/asdf,, -- Focus in direction
for i = 1, 4 do
  hl.bind(focusMod .. hjkl[i], hl.dsp.focus({ direction = ldur[i] }),
    { description = "Window: Focus " .. arrow[i] })
  hl.bind(focusMod .. asdf[i], hl.dsp.focus({ direction = ldur[i] }))
end
--#/# bind = SUPER + SHIFT, hjkl/asdf,, -- Move in direction
local function Move(i)
  local ldur_x = { -0.025, 0.0, 0.0, 0.025 }
  local ldur_y = { 0.0, 0.025, -0.025, 0.0 }
  local x = ldur_x[i]
  local y = ldur_y[i]
  return function()
    local w = hl.get_active_window()
    local dsp
    if (w ~= nil and w.floating) then
      dsp = hl.dsp.window.move({ x = MaybePlus(w.monitor.width * x), y = MaybePlus(w.monitor.height * y), relative = true })
    else
      dsp = hl.dsp.window.move({ direction = ldur[i] })
    end
    hl.dispatch(dsp)
  end
end

for i = 1, 4 do
  hl.bind(ctrlMod .. hjkl[i], Move(i), { description = "Window: Move " .. arrow[i], repeating = true })
end

hl.bind(ctrlMod .. "Q", hl.dsp.window.close(), { description = "Window: Close" })
hl.bind(killMod .. "Q", hl.dsp.exec_cmd("hyprctl kill"), { description = "Window: Forcefully zap a window" })

--# Window split ratio
--#/# binde = SUPER, ;/',, -- Adjust split ratio

local function Resize(x, y)
  return function ()
    local w = hl.get_active_window()
    local dsp
    if w == nil then
      dsp = hl.dsp.window.resize({ x = MaybePlus(1920 * x), y = MaybePlus(1080 * y), relative = true })
    else
      dsp = hl.dsp.window.resize({ x = MaybePlus(w.monitor.width * x), y = MaybePlus(w.monitor.height * y), relative = true })
    end
    hl.dispatch(dsp)
  end
end
local function ResizeXByLayout(x)
  local dspByLayout = {
    ["dwindle"] = hl.dsp.layout("splitratio " .. MaybePlus(x * 4)),
    ["scrolling"] = hl.dsp.layout("colresize " .. MaybePlus(x * 4))
  }
  return function()
    local w = hl.get_active_window()
    if w == nil or w.floating or dspByLayout[w.workspace.tiled_layout] == nil then
      Resize(x, 0)()
    else
      hl.dispatch(dspByLayout[w.workspace.tiled_layout])
    end
  end
end
hl.bind(ctrlMod .. "Left", ResizeXByLayout(-0.025), { repeating = true })
hl.bind(ctrlMod .. "Down", Resize(0, -0.025), { repeating = true })
hl.bind(ctrlMod .. "Up", Resize(0, 0.025), { repeating = true })
hl.bind(ctrlMod .. "Right", ResizeXByLayout(0.025), { repeating = true })
--# Positioning mode
hl.bind(ctrlMod .. "W", hl.dsp.window.float({ action = "toggle" }), { description = "Window: Float/Tile" })
hl.bind(ctrlMod .. "Return", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
  { description = "Window: Maximize" })
hl.bind(ctrlMod .. "ALT + Return", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
  { description = "Window: Fullscreen" })
hl.bind(killMod .. "Return", hl.dsp.window.fullscreen_state({ internal = 0, client = 3, action = "toggle" }),
  { description = "Window: Fullscreen spoof" })
hl.bind(ctrlMod .. "P", hl.dsp.window.pin(), { description = "Window: Pin" })

--#/# bind = SUPER+ALT, Hash,, -- Send to workspace -- (1, 2, 3,...)
for i = 1, max_workspaces do
  hl.bind(ctrlMod .. "ALT + " .. (i % 10), function()
    hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
  end, { description = "Window: Send to workspace " .. i })
end

for i = 1, max_workspaces do
  local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
  hl.bind(ctrlMod .. "ALT + code:" .. numpadkey[i], function()
    hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
  end)
end
--# We also use raw keycodes because some keyboard layouts register number keys as different chars. The codes can be verified with `wev`
-- for i = 1, max_workspaces do
--     local numberkey = { 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 }
--     hl.bind(ctrlMod .. "ALT + code:" .. numberkey[i], function()
--         hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
--     end)
-- end
--# keypad numbers

hl.bind(ctrlMod .. "0",
  hl.dsp.window.move({ workspace = "special:special", follow = false }), { description = "Window: Send to scratchpad" })

--##! Workspace
--# Switching
--#/# bind = SUPER, Hash,, -- Focus workspace -- (1, 2, 3,...)
for i = 1, max_workspaces do
  hl.bind(focusMod .. (i % 10), function()
    hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
  end, { description = "Workspace: Focus " .. i })
end
--# We also use raw keycodes because some keyboard layouts register number keys as different chars. The codes can be verified with `wev`
for i = 1, max_workspaces do
  local numberkey = { 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 }
  hl.bind(focusMod .. "code:" .. numberkey[i], function()
    hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
  end)
end
--# keypad numbers
for i = 1, max_workspaces do
  local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
  hl.bind(focusMod .. "code:" .. numpadkey[i], function()
    hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
  end)
end

--## Special
hl.bind(focusMod .. "0", hl.dsp.workspace.toggle_special("special"), { description = "Workspace: Toggle scratchpad" })

--##! Virtual machines
hl.define_submap("virtual-machine", function()
  local vmBind = killMod .. "ALT + F1"
  hl.bind(vmBind, function()
    local currentsubmap = hl.get_current_submap()
    if currentsubmap == "virtual-machine" then
      hl.dispatch(hl.dsp.exec_cmd(
        "notify-send 'Exited Virtual Machine submap' 'Keybinds re-enabled' -a 'Hyprland'"))
      hl.dispatch(hl.dsp.submap("reset"))
    elseif currentsubmap == "" then
      hl.dispatch(hl.dsp.exec_cmd(
        "notify-send 'Entered Virtual Machine submap' 'Keybinds disabled. hit " .. vmBind .. " to escape' -a 'Hyprland'"))
      hl.dispatch(hl.dsp.submap("virtual-machine"))
    end
  end, { submap_universal = true })
end)


--##! Session
hl.bind(killMod .. "L", hl.dsp.exec_cmd("loginctl lock-session"), { description = "Session: Lock" })
hl.bind(killMod .. "ALT + Delete", hl.dsp.exec_cmd("systemctl suspend || loginctl suspend"),
  { description = "Session: Sleep" })
-- hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("systemctl suspend || loginctl suspend"), {} ) -- # [hidden] Suspend when laptop lid is closed, uncomment if for whatever reason it's not the default behavior

hl.bind(killMod .. "Delete", hl.dsp.exec_cmd("systemctl poweroff || loginctl poweroff"),
  { description = "Session: Shut down" })


--##! Apps
hl.bind(launchMod .. "Grave", hl.dsp.exec_cmd(terminal), { description = "App: Terminal" })
hl.bind(launchMod .. "E", hl.dsp.exec_cmd(fileManager), { description = "App: File manager" })
hl.bind(launchMod .. "B", hl.dsp.exec_cmd(browser), { description = "App: Browser" })
hl.bind(launchMod .. "N", hl.dsp.exec_cmd(codeEditor), { description = "App: Code editor" })
hl.bind(launchMod .. "ALT + W", hl.dsp.exec_cmd(officeSoftware), { description = "App: Office software" })
hl.bind(launchMod .. "X", hl.dsp.exec_cmd(textEditor), { description = "App: Text editor" })
hl.bind(launchMod .. "XF86AudioRaiseVolume", hl.dsp.exec_cmd(volumeMixer), { description = "App: Volume mixer" })
hl.bind(launchMod .. "XF86AudioLowerVolume", hl.dsp.exec_cmd(volumeMixer))
hl.bind(launchMod .. "Comma", hl.dsp.exec_cmd(settingsApp), { description = "App: Settings app" })
hl.bind(launchMod .. "Escape", hl.dsp.exec_cmd(taskManager), { description = "App: Task manager" })

--# Cursed stuff
--## Make window not amogus large
hl.bind(ctrlMod .. "Backslash", hl.dsp.window.resize({ x = 640, y = 480, "exact" }))
