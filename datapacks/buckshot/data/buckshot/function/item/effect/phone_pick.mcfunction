# Called when there's at least one shell after the current one. .size buckshot is how many.
function buckshot:roll
scoreboard players add .roll buckshot 1
execute store result storage buckshot:item pick.index int 1 run scoreboard players get .roll buckshot
scoreboard players add .roll buckshot 1
execute store result storage buckshot:item pick.number int 1 run scoreboard players get .roll buckshot
function buckshot:item/effect/phone_read with storage buckshot:item pick
