# Called by an admin to remove every menu chest.
execute as @e[type=minecraft:marker,tag=myst.menu_chest] at @s run function myst:test/menu/chest/remove_this
