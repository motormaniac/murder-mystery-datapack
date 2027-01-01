# Called as a seat during a game, to turn its charges into text.
execute if score @s buckshot.charges matches ..-1 run return run data modify storage buckshot:text bolts set value {text:"\nDead",color:"dark_gray"}
execute if score @s buckshot.charges matches 0 run return run data modify storage buckshot:text bolts set value {text:"\nNo charges left",color:"red"}
execute store result storage buckshot:text args.charges int 1 run scoreboard players get @s buckshot.charges
function buckshot:seat/get_bolts with storage buckshot:text args
