if is_file_exists(HOME .. "/.config/hypr/custom/variables.lua") then
  require("custom.variables")
end

hl.bind(launchMod .. "ALT + Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
  { description = "Edit user keybinds" })

hl.bind(ctrlMod .. "Semicolon", hl.dsp.layout("promote"), { description = "Scrolling: Promote column" })
hl.bind(ctrlMod .. "ALT + H", hl.dsp.layout("swapcol l"), { description = "Scrolling: Swap left" })
hl.bind(ctrlMod .. "ALT + L", hl.dsp.layout("swapcol r"), { description = "Scrolling: Swap right" })

for i = 1, 4 do
  local x = { -5, 0, 0, 5 }
  local y = { 0, 5, -5, 0 }
  hl.bind(focusMod .. arrow[i], hl.dsp.exec_cmd("ydotool mousemove -x " .. x[i] .. " -y " .. y[i]),
    { description = "Mouse: " .. arrow[i], repeating = true })
  hl.bind(focusMod .. "ALT + " .. hnpe[i], hl.dsp.exec_cmd("ydotool mousemove -w -x " .. x[i] .. " -y " .. y[i]),
    { description = "Mouse: Scroll " .. arrow[i], repeating = true })
end

hl.bind(focusMod .. "Home", hl.dsp.exec_cmd("ydotool click 0xC0"), { description = "Mouse: Left click" })
hl.bind(focusMod .. "ALT + Home", hl.dsp.exec_cmd("ydotool key 29:1; ydotool click 0xC0; ydotool key 29:0"), { description = "Mouse: Ctrl click" })
hl.bind(focusMod .. "Next", hl.dsp.exec_cmd("ydotool click 0xC1"), { description = "Mouse: Right click" })
local dragging = false
local function toggleDrag()
  local bitmask
  if dragging then
    bitmask = "0x80"
    dragging = false
  else
    bitmask = "0x40"
    dragging = true
  end
  hl.exec_cmd("ydotool click " .. bitmask)
end
hl.bind(focusMod .. "Prior", toggleDrag, { description = "Mouse: Toggle drag" })
hl.bind(focusMod .. "End", hl.dsp.exec_cmd("wl-kbptr -o modes=floating,click -o mode_floating.source=detect"),
  { description = "Mouse: Auto areas" })

local function muteActive()
  local w = hl.get_active_window()
  if w ~= nil then
    hl.exec_cmd("wpctl set-mute -p " .. w.pid .. " toggle")
  end
end
hl.bind(focusMod .. "ALT + M", muteActive, { locked = true })

hl.bind(killMod .. "D", hl.dsp.dpms({ monitor = 'HDMI-A-1', action = 'disable' }))
hl.bind(killMod .. "ALT + D", hl.dsp.dpms({ monitor = 'HDMI-A-1', action = 'enable' }))
hl.bind(ctrlMod .. "F1", hl.dsp.workspace.move({ monitor = 'HDMI-A-1' }))
