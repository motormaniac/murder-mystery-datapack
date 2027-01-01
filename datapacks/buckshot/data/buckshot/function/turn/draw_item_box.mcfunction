# Called as and at each of the current player's items.
scoreboard players operation .box_type buckshot = @s buckshot.type
execute store result storage buckshot:text item.code int 1 run scoreboard players get @s buckshot.code
execute positioned ~ ~-0.1 ~ run function buckshot:turn/add_item_box with storage buckshot:text item
scoreboard players set .box_type buckshot 0
