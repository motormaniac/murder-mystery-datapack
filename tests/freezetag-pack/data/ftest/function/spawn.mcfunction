# Called once the chunk has loaded. Spawns a fake seeker and 3 fake hiders, and starts a game.
summon mannequin 5 100 5 {Tags:["ftest.s","ftest.player"],NoGravity:true,CustomName:"Seeker"}
summon mannequin 6 100 5 {Tags:["ftest.a","ftest.player"],NoGravity:true,CustomName:"Hider A"}
summon mannequin 7 100 5 {Tags:["ftest.b","ftest.player"],NoGravity:true,CustomName:"Hider B"}
summon mannequin 8 100 5 {Tags:["ftest.c","ftest.player"],NoGravity:true,CustomName:"Hider C"}
team join freeze.seeker @e[tag=ftest.s]
function ftest:give_timed
function freeze:start
# Only real players join by themselves.
execute as @e[tag=ftest.player] run function freeze:player/join
