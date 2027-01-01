# Called to ask player 1 a question where skipping picks nobody, choosing for NPC A instead of themselves.
scoreboard players operation @e[tag=mtest.p1] myst.chooser = @e[tag=mtest.a,limit=1] myst.id
tag @e[tag=mtest.npc] add myst.option
execute as @e[tag=mtest.p1] at @s run function myst:booth/ask {question:3,picks:1,skip:"none",title:"Vote"}
