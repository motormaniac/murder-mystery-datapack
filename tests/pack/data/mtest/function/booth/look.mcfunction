# Called as player 1 at their eyes, to look at the middle of the target. Heads are half a block tall, and buttons are text.
execute if entity @e[tag=mtest.target,tag=myst.choice] at @e[tag=mtest.target,limit=1] run summon marker ~ ~0.25 ~ {Tags:["mtest.point"]}
execute unless entity @e[tag=mtest.target,tag=myst.choice] at @e[tag=mtest.target,limit=1] run summon marker ~ ~0.1 ~ {Tags:["mtest.point"]}
rotate @s facing entity @e[tag=mtest.point,limit=1] feet
kill @e[tag=mtest.point]
