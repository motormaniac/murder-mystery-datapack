# Called to ask both fake players to pick 3 NPCs.
tag @e[tag=mtest.npc] add myst.option
execute as @e[tag=mtest.p1] at @s run function myst:booth/ask {question:2,picks:3,skip:"random",title:"It's a test"}
tag @e[tag=mtest.npc] add myst.option
execute as @e[tag=mtest.p2] at @s run function myst:booth/ask {question:2,picks:3,skip:"random",title:"It's a test"}
