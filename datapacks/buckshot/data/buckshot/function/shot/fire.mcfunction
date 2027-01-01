# Called after aiming. Fires the current shell at the seat in .target buckshot.game.
execute store result score .live buckshot run data get storage buckshot:game shells[0].live
data remove storage buckshot:game shells[0]
scoreboard players set .damage buckshot 1
execute if score .sawn buckshot.game matches 1 run scoreboard players set .damage buckshot 2
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot] if score @s buckshot.seat = .target buckshot.game run tag @s add buckshot.aimed
scoreboard players operation .wait buckshot.game = .shot_delay buckshot.global
data modify storage buckshot:game next set value "turn/end"
execute if score .live buckshot matches 1 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:shot/live
execute if score .live buckshot matches 0 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:shot/blank
tag @e[tag=buckshot.aimed] remove buckshot.aimed
# The saw only lasts for one shell, even if it's blank.
function buckshot:shot/unsaw
