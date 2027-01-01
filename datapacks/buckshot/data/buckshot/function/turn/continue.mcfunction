# Called when the current player can act, at the start of their turn and after each item or extra turn.
execute store result score .shells buckshot if data storage buckshot:game shells[]
execute unless entity @e[tag=buckshot.active,tag=buckshot.alive] run return run function buckshot:turn/end
execute if score .shells buckshot matches 0 run return run function buckshot:turn/end
function buckshot:shot/rest
execute as @e[tag=buckshot.active] at @s run function buckshot:turn/draw
