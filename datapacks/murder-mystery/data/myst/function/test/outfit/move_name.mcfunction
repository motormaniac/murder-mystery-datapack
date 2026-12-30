# Called as and at each character wearing a test outfit, every tick. Moves their floating name above them.
scoreboard players operation .id myst = @s myst.id
execute as @e[type=minecraft:text_display,tag=myst.name_tag] if score @s myst.id = .id myst run tp @s ~ ~2.1 ~
