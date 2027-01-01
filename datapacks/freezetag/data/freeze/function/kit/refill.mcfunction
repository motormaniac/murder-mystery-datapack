# Called as a player in the game. Fills up the kit items in their hands, which are the only ones they can use.
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{freeze:{kit:1b}},minecraft:count~{max:63}] run item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:64}
execute if items entity @s weapon.offhand *[minecraft:custom_data~{freeze:{kit:1b}},minecraft:count~{max:63}] run item modify entity @s weapon.offhand {type:"minecraft:set_count",count:64}
