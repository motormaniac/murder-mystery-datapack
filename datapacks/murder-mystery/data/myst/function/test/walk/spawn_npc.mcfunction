# Called where a new NPC should stand. Gives it the next name, and starts it walking if there are waypoints.
data modify storage myst:npc names set value ["Butler","Maid","Cook","Gardener","Driver","Nanny","Painter","Doctor","Pianist","Guard"]
execute store result score .names myst run data get storage myst:npc names
execute store result storage myst:npc spawn.index int 1 run scoreboard players get #next_name myst
function myst:test/walk/pick_name with storage myst:npc spawn
function myst:npc/spawn with storage myst:npc spawn
scoreboard players add #next_name myst 1
execute if score #next_name myst >= .names myst run scoreboard players set #next_name myst 0

execute if entity @e[type=minecraft:marker,tag=myst.waypoint] as @e[type=minecraft:mannequin,tag=myst.npc,tag=!myst.character] at @s run function myst:test/walk/begin
