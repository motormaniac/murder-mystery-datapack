# Runs as and at a player who just punched an NPC. HurtTime is 10 only on the tick it was hit.
advancement revoke @s only myst:touch/npc
scoreboard players operation #a myst.var = @s myst.id
tag @s add myst.toucher
execute as @e[type=mannequin,tag=myst.npc,distance=..8,nbt={HurtTime:10s}] run function myst:touch/on_npc_find
tag @s remove myst.toucher
