# Called by the server every tick while a round is being played. Gives everyone a powerup each time the timer runs out.
scoreboard players remove .next_powerup freeze.global 1
execute if score .next_powerup freeze.global matches 1.. run return 0
scoreboard players operation .next_powerup freeze.global = .powerup_gap freeze.global
execute as @a[tag=freeze.player] at @s run function freeze:powerup/give
