# Called as an NPC being deleted. Removes its floating name from the outfit test.
scoreboard players operation .id myst = @s myst.id
execute as @e[type=minecraft:text_display,tag=myst.name_tag] if score @s myst.id = .id myst run kill @s
