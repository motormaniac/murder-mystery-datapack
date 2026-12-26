# Spawn a test NPC here. Usage: /function myst:npc/spawn {name:"Butler"}
$summon minecraft:mannequin ~ ~ ~ {Tags:["myst.npc","myst.new"],CustomName:"$(name)",CustomNameVisible:true,immovable:true}
execute as @e[type=mannequin,tag=myst.new] run function myst:npc/init
