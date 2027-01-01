# Called every quarter block along a player's line of sight. Tags the first choice or button it reaches myst.hit.
# dx=0 checks a whole block, so check two overlapping ones to only hit things within 0.2 blocks of this point.
execute positioned ~-0.8 ~-0.8 ~-0.8 as @e[tag=myst.aimable,tag=myst.here,dx=0,dy=0,dz=0] positioned ~0.6 ~0.6 ~0.6 if entity @s[dx=0,dy=0,dz=0] unless entity @e[tag=myst.hit] run tag @s add myst.hit
execute if entity @e[tag=myst.hit] run return 0
scoreboard players remove .steps myst 1
execute if score .steps myst matches 1.. positioned ^ ^ ^0.25 run function myst:booth/aim_step
