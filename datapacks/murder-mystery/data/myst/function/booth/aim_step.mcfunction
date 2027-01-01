# Called every tenth of a block along a player's line of sight. Tags the first click box it reaches myst.hit.
# dx=0 checks a whole block, so check two overlapping ones to only hit boxes within 0.05 blocks of this point.
execute positioned ~-0.95 ~-0.95 ~-0.95 as @e[tag=myst.booth_hitbox,tag=myst.here,dx=0,dy=0,dz=0] positioned ~0.9 ~0.9 ~0.9 if entity @s[dx=0,dy=0,dz=0] unless entity @e[tag=myst.hit] run tag @s add myst.hit
execute if entity @e[tag=myst.hit] run return 0
scoreboard players remove .steps myst 1
execute if score .steps myst matches 1.. positioned ^ ^ ^0.1 run function myst:booth/aim_step
