# Called to build a table and spawn 4 fake players.
execute positioned 0 100 -4 rotated 0 0 run function buckshot:build
summon mannequin 6 100 6 {Tags:["btest.player","btest.p1"],NoGravity:true,CustomName:"One"}
summon mannequin 6 100 7 {Tags:["btest.player","btest.p2"],NoGravity:true,CustomName:"Two"}
summon mannequin 6 100 8 {Tags:["btest.player","btest.p3"],NoGravity:true,CustomName:"Three"}
summon mannequin 6 100 9 {Tags:["btest.player","btest.p4"],NoGravity:true,CustomName:"Four"}
