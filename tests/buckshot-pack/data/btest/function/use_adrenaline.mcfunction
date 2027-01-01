# Called to have seat 1 use its own Adrenaline.
execute unless entity @e[tag=buckshot.item,scores={buckshot.seat=1,buckshot.type=8}] as @e[tag=buckshot.active] run function buckshot:item/give {type:8}
scoreboard players operation .target buckshot = @e[type=item_display,tag=buckshot.item,scores={buckshot.seat=1,buckshot.type=8},limit=1] buckshot.code
scoreboard players set .action buckshot 4
function buckshot:click/run
