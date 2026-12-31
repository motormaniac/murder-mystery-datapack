# Called as a moving NPC on the ground, before its motion is set. Jumps at random, or if something is in the way.
execute store result score .roll myst run random value 1..100
execute if score .roll myst > .npc_jump_chance myst.global unless score .blocked myst >= .npc_blocked_jump myst.global run return 0
execute store result storage myst:walk motion[1] double 0.01 run scoreboard players get .npc_jump_power myst.global
