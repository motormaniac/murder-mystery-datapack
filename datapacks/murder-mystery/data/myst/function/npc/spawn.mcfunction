# Called by an admin, where the NPC should stand. Takes its name, such as {name:"Butler"}.
$summon minecraft:mannequin ~ ~ ~ {Tags:["myst.npc"],CustomName:"$(name)",CustomNameVisible:true,hide_description:true,immovable:true}
