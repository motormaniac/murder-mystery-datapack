# Called as and at an NPC that is tapping back. Takes how far it can reach, in blocks.
$execute as @e[tag=myst.character,tag=!myst.replier,distance=..$(blocks)] run function myst:npc/reply_to
