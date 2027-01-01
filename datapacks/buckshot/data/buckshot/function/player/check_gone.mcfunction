# Called as each taken seat, every tick. Its player resets this count while they're online.
scoreboard players add @s buckshot.gone 1
execute if score @s buckshot.gone > .gone_time buckshot.global run function buckshot:seat/vacate
