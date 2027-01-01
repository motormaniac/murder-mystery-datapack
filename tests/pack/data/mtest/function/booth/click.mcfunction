# Called to make player 1 aim at something in their booth and punch. Takes its tag.
function mtest:booth/find
$execute as @e[tag=mtest.p1] at @s anchored eyes run rotate @s facing entity @e[tag=$(tag),tag=mtest.in1,limit=1] eyes
data modify entity @e[tag=mtest.in1,tag=myst.booth_catcher,limit=1] attack set value {player:[I;1,2,3,4],timestamp:1L}
