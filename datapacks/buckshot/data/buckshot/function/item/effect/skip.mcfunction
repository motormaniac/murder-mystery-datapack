# Called when the current player uses Handcuffs or a Jammer. They choose who it affects, unless only one player can be.
tag @e[type=minecraft:marker,tag=buckshot.alive,tag=!buckshot.active,scores={buckshot.skip=0}] add buckshot.choice
execute store result score .count buckshot if entity @e[tag=buckshot.choice]
execute if score .count buckshot matches 1 run scoreboard players operation .target buckshot = @e[tag=buckshot.choice,limit=1] buckshot.seat
execute if score .count buckshot matches 1 run tag @e[tag=buckshot.choice] remove buckshot.choice
execute if score .count buckshot matches 1 run return run function buckshot:item/skip_target
# Stop the clock until they click.
scoreboard players set .wait buckshot.game 0
scoreboard players set .pending buckshot.game 1
execute as @e[tag=buckshot.active] at @s run function buckshot:item/draw_skip
