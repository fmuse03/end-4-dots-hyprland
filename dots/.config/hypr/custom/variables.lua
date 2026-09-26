focusMod = "SUPER + "
launchMod = "SUPER + SHIFT + "
ctrlMod = "SUPER + CTRL + "
killMod = "SUPER + CTRL + SHIFT + "

hjkl = { "H", "J", "K", "L" }
asdf = { "A", "S", "D", "F" }
arrow = { "Left", "Down", "Up", "Right" }
ldur = { "l", "d", "u", "r" }
hnpe = { "Home", "Next", "Prior", "End" }

max_workspaces = 5

function MaybePlus(v)
  if v >= 0 then
    return "+" .. v
  end
  return v
end

terminal = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'kitty -1' 'foot' 'alacritty' 'wezterm' 'konsole' 'kgx' 'uxterm' 'xterm'"
fileManager = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'kitty -1 fish -c yazi' 'dolphin' 'nautilus' 'nemo' 'thunar'"
browser = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'vivaldi' 'zen-browser' 'firefox' 'brave' 'chromium' 'google-chrome-stable' 'microsoft-edge-stable' 'opera' 'librewolf'"
codeEditor = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'command -v helix && kitty -1 helix' 'codium' 'windsurf' 'antigravity' 'code' 'cursor' 'zed' 'zedit' 'zeditor' 'kate' 'gnome-text-editor' 'emacs' 'command -v nvim && kitty -1 nvim' 'command -v micro && kitty -1 micro'"
officeSoftware = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'libreoffice' 'wps' 'onlyoffice-desktopeditors'"
textEditor = codeEditor .. " 'kate' 'gnome-text-editor' 'emacs'"
taskManager = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'gnome-system-monitor' 'plasma-systemmonitor --page-name Processes' 'command -v btop && kitty -1 fish -c btop'"
