# Called once the booths have loaded. Spawns 2 fake players and 13 NPCs away from the booths.
execute store result score .n mtest if entity @e[type=marker,tag=myst.booth_spot]
execute store success score .ok mtest if score .n mtest = .booth_count myst.global
function mtest:pass_if {name:"every booth is built"}
summon mannequin 5 100 -50 {Tags:["mtest.p1","mtest.player"],NoGravity:true,CustomName:"One",Rotation:[90f,10f]}
summon mannequin 9 100 -50 {Tags:["mtest.p2","mtest.player"],NoGravity:true,CustomName:"Two"}
execute as @e[tag=mtest.player] run function myst:character/init
execute positioned 5 100 -40 run function myst:npc/spawn {name:"A"}
execute positioned 6 100 -40 run function myst:npc/spawn {name:"B"}
execute positioned 7 100 -40 run function myst:npc/spawn {name:"C"}
tag @e[tag=myst.npc,name=A] add mtest.a
tag @e[tag=myst.npc,name=B] add mtest.b
tag @e[tag=myst.npc,name=C] add mtest.c
execute positioned 8 100 -40 run function myst:npc/spawn {name:"D"}
execute positioned 9 100 -40 run function myst:npc/spawn {name:"E"}
execute positioned 10 100 -40 run function myst:npc/spawn {name:"F"}
execute positioned 11 100 -40 run function myst:npc/spawn {name:"G"}
execute positioned 12 100 -40 run function myst:npc/spawn {name:"H"}
execute positioned 13 100 -40 run function myst:npc/spawn {name:"I"}
execute positioned 14 100 -40 run function myst:npc/spawn {name:"J"}
execute positioned 15 100 -40 run function myst:npc/spawn {name:"K"}
execute positioned 16 100 -40 run function myst:npc/spawn {name:"L"}
execute positioned 17 100 -40 run function myst:npc/spawn {name:"M"}
item replace entity @e[tag=mtest.a] armor.head with player_head[profile={name:"MHF_Pig"}]
data modify entity @e[tag=mtest.b,limit=1] profile set value {name:"MHF_Cow"}
tag @e[tag=myst.npc] add mtest.npc
