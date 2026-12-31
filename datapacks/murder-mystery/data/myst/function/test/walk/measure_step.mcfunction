# Called as a temporary marker placed one step in front of a walking NPC.
execute store result score .step_x myst run data get entity @s Pos[0] 10000
execute store result score .step_z myst run data get entity @s Pos[2] 10000
kill @s
