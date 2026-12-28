# Called as a player who has never joined before.
scoreboard players add #last_id myst 1
scoreboard players operation @s myst.id = #last_id myst
scoreboard players set @s myst.shake_ready 0
