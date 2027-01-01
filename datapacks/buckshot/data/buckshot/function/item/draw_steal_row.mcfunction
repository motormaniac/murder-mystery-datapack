# Called at the current player's seat, for each seat around the table until everything that can be stolen is drawn.
scoreboard players add .from buckshot 1
execute if score .from buckshot matches 5.. run scoreboard players set .from buckshot 1
scoreboard players set .drawn buckshot 0
execute as @e[tag=buckshot.stealable] if score @s buckshot.seat = .from buckshot run function buckshot:item/draw_steal_item
execute if score .drawn buckshot matches 1 run scoreboard players add .row buckshot 1
execute if entity @e[tag=buckshot.stealable] run function buckshot:item/draw_steal_row
