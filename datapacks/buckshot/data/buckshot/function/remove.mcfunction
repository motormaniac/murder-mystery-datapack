# Called to remove the table, ending any game.
execute as @e[tag=buckshot.player] run function buckshot:player/forget
kill @e[tag=buckshot.part]
scoreboard players set .playing buckshot.game 0
scoreboard players set .wait buckshot.game 0
