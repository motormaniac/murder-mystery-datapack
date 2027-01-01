# Called when only one player is still at the table.
execute as @e[type=minecraft:marker,tag=buckshot.taken] run tag @s add buckshot.winner
function buckshot:game/win
