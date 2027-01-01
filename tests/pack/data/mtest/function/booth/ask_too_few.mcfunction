# Called to ask player 1 to pick 3 of 2 characters.
tag @e[tag=mtest.a] add myst.option
tag @e[tag=mtest.b] add myst.option
execute as @e[tag=mtest.p1] at @s run function myst:booth/ask {question:4,picks:3,skip:"random",title:"Too few"}
