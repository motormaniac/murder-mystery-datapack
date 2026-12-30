# Called by an admin to end the outfit test, and before each new one.
execute as @e[tag=myst.dressed] run function myst:test/outfit/undress
kill @e[type=minecraft:text_display,tag=myst.name_tag]
kill @e[type=minecraft:mannequin,tag=myst.test_body]
