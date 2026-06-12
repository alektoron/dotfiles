require("hyprland.variables")


hl.on("hyprland.start", function ()
    -- hl.exec_cmd("steam -silent")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("blueman-tray")
    hl.exec_cmd("waybar & ".. browser)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("dunst -conf ~/.conf/dunst/dunstrc")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")

    hl.exec_cmd("wl-paste --type text --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")
    hl.exec_cmd("wl-paste --type image --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")
end)
