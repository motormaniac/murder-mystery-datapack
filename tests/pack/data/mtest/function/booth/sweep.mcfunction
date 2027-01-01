# Called every tick to aim at the next target nobody has reached yet, after marking the one reached last tick.
function mtest:booth/find
execute as @e[tag=mtest.target,tag=myst.aimed] run tag @s add mtest.reached
tag @e[tag=mtest.target] add mtest.tried
tag @e[tag=mtest.target] remove mtest.target
tag @e[tag=mtest.in1,tag=myst.aimable,tag=!mtest.tried,limit=1] add mtest.target
execute as @e[tag=mtest.p1] at @s anchored eyes run rotate @s facing entity @e[tag=mtest.target,limit=1] eyes
