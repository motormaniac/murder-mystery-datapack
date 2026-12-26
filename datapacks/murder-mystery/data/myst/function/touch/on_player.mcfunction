# Runs as a player who was just punched by another player
advancement revoke @s only myst:touch/player
scoreboard players set #a myst.var 0
execute on attacker run scoreboard players operation #a myst.var = @s myst.id
scoreboard players operation #b myst.var = @s myst.id
execute if score #a myst.var matches 1.. run function myst:touch/record
