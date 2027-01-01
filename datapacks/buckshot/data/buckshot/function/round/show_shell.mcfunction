# Called at the center of the table, once for each shell. All the live ones come first, so this doesn't give away the order.
# Each is 0.2 blocks from the last, centered on the table.
scoreboard players operation .x buckshot = .index buckshot
scoreboard players operation .x buckshot += .index buckshot
scoreboard players add .x buckshot 1
scoreboard players operation .x buckshot -= .total buckshot
execute store result storage buckshot:text shell.x double 0.1 run scoreboard players get .x buckshot
data modify storage buckshot:text shell.block set value "minecraft:light_gray_concrete"
execute if score .index buckshot < .live buckshot.game run data modify storage buckshot:text shell.block set value "minecraft:red_concrete"
function buckshot:round/summon_shell with storage buckshot:text shell
scoreboard players add .index buckshot 1
execute if score .index buckshot < .total buckshot run function buckshot:round/show_shell
