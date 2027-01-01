# Called after an item leaves the table. Runs the effect of the one in .type buckshot for the current player.
function buckshot:panel/clear
function buckshot:item/look_up
tellraw @a[tag=buckshot.player] [{entity:"@e[tag=buckshot.active]",nbt:"data.name",interpret:true},{text:" uses ",color:"gray"},{storage:"buckshot:item",nbt:"info.name",color:"aqua"}]
scoreboard players operation .wait buckshot.game = .item_delay buckshot.global
data modify storage buckshot:game next set value "turn/continue"
execute if score .type buckshot matches 1 run function buckshot:item/effect/glass
execute if score .type buckshot matches 2 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:item/effect/beer
execute if score .type buckshot matches 3 as @e[tag=buckshot.active] at @s run function buckshot:item/effect/cigarettes
execute if score .type buckshot matches 4 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:item/effect/saw
execute if score .type buckshot matches 5 run function buckshot:item/effect/skip
execute if score .type buckshot matches 6 run function buckshot:item/effect/phone
execute if score .type buckshot matches 7 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:item/effect/inverter
execute if score .type buckshot matches 8 run function buckshot:item/effect/adrenaline
execute if score .type buckshot matches 9 as @e[tag=buckshot.active] at @s run function buckshot:item/effect/medicine
execute if score .type buckshot matches 10 run function buckshot:item/effect/skip
execute if score .type buckshot matches 11 at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:item/effect/remote
