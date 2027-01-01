# Called as each of seat 1's items. Looks at it from the player's eyes, and counts it if its own box is the first thing in the way.
scoreboard players operation .steps buckshot = .aim_steps buckshot.global
tag @s add btest.aim
execute at @e[tag=buckshot.seat_spot,scores={buckshot.seat=1}] positioned ~ ~1.62 ~ facing entity @e[tag=btest.aim,limit=1] feet run function buckshot:player/aim_step
tag @s remove btest.aim
execute if score @s buckshot.code = @e[tag=buckshot.hit,limit=1] buckshot.target run scoreboard players add .reached btest 1
tag @e[tag=buckshot.hit] remove buckshot.hit
