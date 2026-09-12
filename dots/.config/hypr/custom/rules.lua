-- ######## Workspace rules ########
hl.workspace_rule({ workspace = "special:special", default_name = "S" })
hl.workspace_rule({ workspace = "4", layout = "monocle" })

-- ######## Window rules ########
hl.window_rule({ match = { fullscreen = true }, rounding = 0 })
hl.window_rule({ match = { initial_class = ".*" }, no_blur = true })
hl.window_rule({ match = { pin = true }, border_size = 3 })

hl.window_rule({ match = { initial_class = "HeavenBurnsRed|Hollow Knight Silksong|KingdomTwoCrowns|Minecraft.*|steam_app_.*" }, tag =
"+game" })
hl.window_rule({ match = { initial_title = "Terraria.*" }, tag = "+game" })
hl.window_rule({ match = { xdg_tag = "proton-game" }, tag = "+game" })
hl.window_rule({ match = { initial_class = "io.github.elyprismlauncher.ElyPrismLauncher|org.prismlauncher.PrismLauncher|steam" }, tag =
"+game_launcher" })
hl.window_rule({ match = { initial_class = "steam_app_.*", initial_title = "\\s*" }, tag = "+game_launcher" })
hl.window_rule({ match = { initial_title = "HBR_EN_Gamelauncher" }, tag = "+game_launcher" })
hl.window_rule({ match = { tag = "game_launcher" }, tag = "-game" })
hl.window_rule({ match = { initial_class = "ArmCord|WebCord|com.discordapp.Discord|discord|vesktop" }, tag = "+social" })

hl.window_rule({ match = { tag = "social" }, workspace = 2 })
hl.window_rule({ match = { tag = "game_launcher" }, workspace = 3 })
hl.window_rule({ match = { tag = "game" }, workspace = 4 })
hl.window_rule({ match = { tag = "game" }, fullscreen_state = "1 2" })
hl.window_rule({ match = { tag = "game" }, monitor = 0 })

hl.window_rule({ match = { initial_class = "YouTube Music" }, workspace = "special" })
hl.window_rule({ match = { initial_class = "steam", initial_title = "Friends List # Steam Friends List" }, float = true })
hl.window_rule({ match = { initial_class = "steam", initial_title = "Steam Settings # Steam Settings" }, float = true })
hl.window_rule({ match = { initial_class = "steam" }, no_initial_focus = true })
hl.window_rule({ match = { initial_class = "HeavenBurnsRed" }, render_unfocused = true })

hl.window_rule({ match = { initial_class = ".*" }, opacity = "0.99 0.97 1.00" })
hl.window_rule({ match = { initial_class = "kitty" }, opacity = "0.99 0.99 0.99" })
hl.window_rule({ match = { tag = "game" }, opacity = "1.00 0.99 1.00 override" })
hl.window_rule({ match = { tag = "social" }, opacity = "0.99 0.99 0.99" })
