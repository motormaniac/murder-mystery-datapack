# Called after aiming at all 13 choices and both buttons.
execute store result score .n mtest if entity @e[tag=mtest.reached]
execute store success score .ok mtest if score .n mtest matches 15
function mtest:pass_if {name:"all 13 choices and both buttons are covered by their own click box"}
# Measure from the player's eyes. Phones reach about 3 blocks.
execute store result score .n mtest as @e[tag=mtest.p1] at @s positioned ~ ~1.62 ~ if entity @e[tag=mtest.in1,tag=myst.booth_hitbox,distance=..3]
execute store success score .ok mtest if score .n mtest matches 15
function mtest:pass_if {name:"every click box is close enough to tap"}
