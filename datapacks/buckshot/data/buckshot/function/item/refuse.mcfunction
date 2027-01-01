# Called when the current player can't use an item. Takes the reason.
scoreboard players set .usable buckshot 0
tag @e[tag=buckshot.active] add buckshot.told
$execute as @a[tag=buckshot.player] if score @s buckshot.seat = @e[tag=buckshot.told,limit=1] buckshot.seat run tellraw @s {text:"$(why)",color:"red"}
tag @e[tag=buckshot.told] remove buckshot.told
