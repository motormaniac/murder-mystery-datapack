# Called as and at the player whose turn it is, every tick while they can click. Describes the item they're looking at.
scoreboard players operation .steps buckshot = .aim_steps buckshot.global
execute anchored eyes positioned ^ ^ ^ run function buckshot:player/aim_step
execute unless entity @e[tag=buckshot.hit] run return 0
scoreboard players operation .type buckshot = @e[tag=buckshot.hit,limit=1] buckshot.type
tag @e[tag=buckshot.hit] remove buckshot.hit
execute unless score .type buckshot matches 1.. run return 0
function buckshot:item/look_up
title @s actionbar [{storage:"buckshot:item",nbt:"info.name",bold:true},{text:": ",bold:false},{storage:"buckshot:item",nbt:"info.help",bold:false}]
