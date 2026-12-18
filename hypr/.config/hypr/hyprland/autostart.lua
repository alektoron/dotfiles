require("hyprland.variables")


hl.on("hyprland.start", function ()
    -- hl.exec_cmd("steam -silent")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-tray")
    hl.exec_cmd("waybar & ".. browser)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("dunst -conf ~/.config/dunst/dunstrc")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")

    hl.exec_cmd("wl-paste --type text --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")
    hl.exec_cmd("wl-paste --type image --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")

    hl.exec_cmd("hyprctl dispatch exec '[workspace 1 silent] " .. browser .. "'")
    hl.exec_cmd("hyprctl dispatch exec '[workspace 2 silent] " .. terminal .. "'")
    hl.exec_cmd("hyprctl dispatch exec '[workspace 3 silent] " .. file_manager .. "'")
end)
