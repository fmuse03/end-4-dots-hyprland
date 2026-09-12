if is_file_exists(HOME .. "/.config/hypr/custom/variables.lua") then
  require("custom.variables")
end

hl.bind(launchMod .. "ALT + Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )

hl.bind(ctrlMod .. "Semicolon", hl.dsp.layout("promote"), { description = "Scrolling: Promote column" })
hl.bind(ctrlMod .. "ALT + H", hl.dsp.layout("swapcol l"), { description = "Scrolling: Swap left" })
hl.bind(ctrlMod .. "ALT + L", hl.dsp.layout("swapcol r"), { description = "Scrolling: Swap right" })
