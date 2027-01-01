# Called as a seat that can be chosen, at the current player's seat.
tag @s remove buckshot.choice
execute store result storage buckshot:text button.target int 1 run scoreboard players get @s buckshot.seat
execute store result storage buckshot:text button.x double 0.01 run scoreboard players get .x buckshot
scoreboard players remove .x buckshot 90
# The text looks for the name by itself, so @s wouldn't be the seat.
tag @s add buckshot.named
function buckshot:turn/add_target with storage buckshot:text button
tag @s remove buckshot.named
