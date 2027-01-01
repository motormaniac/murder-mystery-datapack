# Called at the current player's seat, for each seat to their left in turn until every choice has a button.
scoreboard players add .seat buckshot 1
execute if score .seat buckshot matches 5.. run scoreboard players set .seat buckshot 1
execute as @e[tag=buckshot.choice] if score @s buckshot.seat = .seat buckshot run function buckshot:turn/draw_target
execute if entity @e[tag=buckshot.choice] run function buckshot:turn/draw_next_target
