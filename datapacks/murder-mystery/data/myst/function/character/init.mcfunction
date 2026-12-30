# Called as a player or NPC that isn't a character yet.
tag @s add myst.character
scoreboard players add #last_id myst 1
scoreboard players operation @s myst.id = #last_id myst
scoreboard players set @s myst.shake_ready 0
