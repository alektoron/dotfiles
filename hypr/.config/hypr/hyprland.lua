
------------------
---- MONITORS ----
------------------

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.monitor({
   output = "eDP-1",
   mode = "preferred",
   position = "0x0",
   scale = 1
})
hl.monitor({
    output = "desc:Samsung Electric Company LC27G7xT H4ZRA01279",
    mode= "preferred",
    position = "1920x0",
    scale = 1
})

require("hyprland.envs")
require("hyprland.autostart")
require("hyprland.general")
require("hyprland.rules")
require("hyprland.keybinds")
