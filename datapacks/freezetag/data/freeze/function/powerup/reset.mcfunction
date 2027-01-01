# Called by the server when a game or round starts, and when a game stops. Removes unused powerups and restarts the timer.
clear @a[tag=freeze.player] *[minecraft:custom_data~{freeze:{powerup:1b}}]
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{freeze:{powerup:1b}}] run kill @s
scoreboard players operation .next_powerup freeze.global = .powerup_gap freeze.global
