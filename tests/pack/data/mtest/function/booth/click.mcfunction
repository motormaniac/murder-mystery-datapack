# Called to make player 1 aim at something in their booth and punch. Takes its tag.
function mtest:booth/find
tag @e remove mtest.target
$tag @e[tag=$(tag),tag=mtest.in1,limit=1] add mtest.target
execute as @e[tag=mtest.p1] at @s anchored eyes run function mtest:booth/look
tag @e remove mtest.target
$scoreboard players operation .slot mtest = @e[tag=$(tag),tag=mtest.in1,limit=1] myst.booth_slot
execute as @e[tag=mtest.in1,tag=myst.booth_hitbox] if score @s myst.booth_slot = .slot mtest run data modify entity @s attack set value {player:[I;1,2,3,4],timestamp:1L}
