# Called by an admin who wants to test the colored armor look on every player and NPC.
# Replaces any armor they're wearing.
function myst:test/outfit/stop
scoreboard objectives add myst.color dummy
scoreboard players set #next_color myst 0
execute as @e[tag=myst.character] at @s run function myst:test/outfit/dress
