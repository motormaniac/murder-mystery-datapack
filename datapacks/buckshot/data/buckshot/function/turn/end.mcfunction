# Called after a shot that ends the turn, or when the current player dies or runs out of shells.
execute store result score .alive buckshot if entity @e[type=minecraft:marker,tag=buckshot.alive]
execute if score .alive buckshot matches ..1 run return run function buckshot:round/end
function buckshot:shot/rest
execute store result score .shells buckshot if data storage buckshot:game shells[]
execute if score .shells buckshot matches 0 run return run function buckshot:round/load
function buckshot:turn/advance
