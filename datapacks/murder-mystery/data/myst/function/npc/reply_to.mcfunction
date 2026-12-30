# Called as each character near an NPC that is tapping back. The NPC is tagged myst.replier.
execute store result storage myst:npc pair.tapper int 1 run scoreboard players get @s myst.id
execute store result storage myst:npc pair.npc int 1 run scoreboard players get @e[tag=myst.replier,limit=1] myst.id
function myst:npc/reply_if_tapped with storage myst:npc pair
