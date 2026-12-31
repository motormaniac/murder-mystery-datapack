# Called as and at a menu chest's marker, every tick. An item missing from the chest means someone clicked it.
execute unless loaded ~ ~ ~ run return 0
execute unless block ~ ~ ~ minecraft:chest run return run kill @s
execute store result score .items myst if items block ~ ~ ~ container.* *[custom_data~{myst:{menu:1b}}]
execute if score .items myst matches 27 run return 0

execute as @e[tag=myst.character] run function myst:test/menu/chest/check_character
function myst:test/menu/chest/draw
