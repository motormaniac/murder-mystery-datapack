# Called to find the name and look of the item in .type buckshot.
execute store result storage buckshot:item pick.type int 1 run scoreboard players get .type buckshot
function buckshot:item/read_info with storage buckshot:item pick
