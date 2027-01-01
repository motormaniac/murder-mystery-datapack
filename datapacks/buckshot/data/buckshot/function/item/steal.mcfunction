# Called when the current player clicks an item to steal. .target buckshot is its code.
execute as @e[type=minecraft:item_display,tag=buckshot.item] if score @s buckshot.code = .target buckshot run tag @s add buckshot.used
execute unless entity @e[tag=buckshot.used] run return 0
scoreboard players operation .type buckshot = @e[tag=buckshot.used,limit=1] buckshot.type
tag @e[tag=buckshot.used] remove buckshot.used
function buckshot:item/check
execute if score .usable buckshot matches 0 run return 0
scoreboard players set .stealing buckshot.game 0
function buckshot:item/consume
function buckshot:item/use
