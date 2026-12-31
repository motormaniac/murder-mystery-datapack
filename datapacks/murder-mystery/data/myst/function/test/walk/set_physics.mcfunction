# Called as an NPC starting a trip, so it's ready for the way NPCs currently move.
# Motion needs gravity to follow stairs, and does nothing to an immovable NPC.
execute if score .npc_use_motion myst.global matches 1 run return run data merge entity @s {NoGravity:0b,immovable:0b}
# Teleporting needs no gravity, or the NPC sinks between steps on stairs.
data merge entity @s {NoGravity:1b,immovable:1b}
