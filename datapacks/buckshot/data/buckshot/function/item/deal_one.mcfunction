# Called as a seat for each item it's dealt.
data modify storage buckshot:item pool set value []
execute if score .glass buckshot.setting matches 1 run data modify storage buckshot:item pool append value 1
execute if score .beer buckshot.setting matches 1 run data modify storage buckshot:item pool append value 2
execute if score .cigarettes buckshot.setting matches 1 run data modify storage buckshot:item pool append value 3
execute if score .saw buckshot.setting matches 1 run data modify storage buckshot:item pool append value 4
execute if score .handcuffs buckshot.setting matches 1 run data modify storage buckshot:item pool append value 5
execute if score .phone buckshot.setting matches 1 run data modify storage buckshot:item pool append value 6
execute if score .inverter buckshot.setting matches 1 run data modify storage buckshot:item pool append value 7
execute if score .adrenaline buckshot.setting matches 1 run data modify storage buckshot:item pool append value 8
execute if score .medicine buckshot.setting matches 1 run data modify storage buckshot:item pool append value 9
execute if score .jammer buckshot.setting matches 1 run data modify storage buckshot:item pool append value 10
# Reversing the order does nothing with 2 players.
execute store result score .alive buckshot if entity @e[type=minecraft:marker,tag=buckshot.alive]
execute if score .alive buckshot matches 3.. if score .remote buckshot.setting matches 1 run data modify storage buckshot:item pool append value 11
execute store result score .size buckshot if data storage buckshot:item pool[]
execute if score .size buckshot matches 0 run return 0
function buckshot:roll
execute store result storage buckshot:item pick.index int 1 run scoreboard players get .roll buckshot
function buckshot:item/read_pool with storage buckshot:item pick
function buckshot:item/add
scoreboard players remove .deal_left buckshot 1
execute if score .deal_left buckshot matches 1.. run function buckshot:item/deal_one
