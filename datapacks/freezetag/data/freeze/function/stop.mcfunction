# Called by an operator to end the game. Takes away everything it gave, and empties the teams.
scoreboard players set .running freeze.global 0
scoreboard players set .reset_in freeze.global 0
scoreboard players add .session freeze.global 1
function freeze:powerup/reset
execute as @e[tag=freeze.player] run function freeze:player/leave
tellraw @a "Freeze tag has stopped"
