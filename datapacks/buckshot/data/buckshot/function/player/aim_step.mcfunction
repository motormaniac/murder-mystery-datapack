# Called every tenth of a block along a player's line of sight. Tags the first button it reaches buckshot.hit.
# dx=0 checks a whole block, so check two overlapping ones to only find boxes within 0.05 blocks of this point.
execute positioned ~-0.95 ~-0.95 ~-0.95 as @e[type=minecraft:interaction,tag=buckshot.box,dx=0,dy=0,dz=0] positioned ~0.9 ~0.9 ~0.9 if entity @s[dx=0,dy=0,dz=0] unless entity @e[tag=buckshot.hit] run tag @s add buckshot.hit
execute if entity @e[tag=buckshot.hit] run return 0
scoreboard players remove .steps buckshot 1
execute if score .steps buckshot matches 1.. positioned ^ ^ ^0.1 run function buckshot:player/aim_step
