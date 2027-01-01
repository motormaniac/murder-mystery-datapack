# Called once for each shell. Picks a random one of those left, so every order is equally likely.
scoreboard players operation .size buckshot = .left buckshot
function buckshot:roll
execute if score .roll buckshot < .live_left buckshot run data modify storage buckshot:game shells append value {live:1b}
execute unless score .roll buckshot < .live_left buckshot run data modify storage buckshot:game shells append value {live:0b}
execute if score .roll buckshot < .live_left buckshot run scoreboard players remove .live_left buckshot 1
scoreboard players remove .left buckshot 1
execute if score .left buckshot matches 1.. run function buckshot:round/add_shell
