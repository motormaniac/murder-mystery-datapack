# Called to give the current player an item and have them use it, without skipping the wait. Takes the type.
$execute as @e[tag=buckshot.active] run function buckshot:item/give {type:$(type)}
$scoreboard players operation .target buckshot = @e[tag=buckshot.item,scores={buckshot.type=$(type)},limit=1] buckshot.code
scoreboard players set .action buckshot 4
function buckshot:click/run
