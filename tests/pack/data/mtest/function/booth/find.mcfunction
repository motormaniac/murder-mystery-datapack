# Called before aiming, to tag player 1's copies of NPCs A, B and C.
tag @e remove mtest.ca
tag @e remove mtest.cb
tag @e remove mtest.cc
tag @e remove mtest.in1
scoreboard players operation .p1 mtest = @e[tag=mtest.p1,limit=1] myst.booth
execute as @e[tag=myst.booth_part] if score @s myst.booth = .p1 mtest run tag @s add mtest.in1
execute as @e[tag=mtest.in1,tag=myst.choice] if score @s myst.id = @e[tag=mtest.a,limit=1] myst.id run tag @s add mtest.ca
execute as @e[tag=mtest.in1,tag=myst.choice] if score @s myst.id = @e[tag=mtest.b,limit=1] myst.id run tag @s add mtest.cb
execute as @e[tag=mtest.in1,tag=myst.choice] if score @s myst.id = @e[tag=mtest.c,limit=1] myst.id run tag @s add mtest.cc
