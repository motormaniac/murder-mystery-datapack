# Called by the server every tick while there's a menu chest.
execute as @e[type=minecraft:marker,tag=myst.menu_chest] at @s run function myst:test/menu/chest/check

# Take back the items that were clicked, after every chest has looked for them.
clear @a *[custom_data~{myst:{menu:1b}}]
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{myst:{menu:1b}}] run kill @s
