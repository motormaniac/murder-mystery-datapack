# Called to ask player 1 the same question again. It has to replace the old picks.
tag @e[tag=mtest.npc] add myst.option
execute as @e[tag=mtest.p1] at @s run function myst:booth/ask {question:2,picks:2,skip:"random",title:"Again"}
