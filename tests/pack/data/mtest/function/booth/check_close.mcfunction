# Called a few ticks after the booths close.
execute store success score .ok mtest positioned 5 100 -50 if entity @e[tag=mtest.p1,distance=..0.1,y_rotation=89..91] positioned 9 100 -50 if entity @e[tag=mtest.p2,distance=..0.1]
function mtest:pass_if {name:"everyone returns to where they were, even after being offline"}
scoreboard players set .n mtest 0
execute at @e[type=marker,tag=myst.booth_spot] store success score .left mtest run fill ~-2 ~ ~3 ~2 ~3 ~3 stone replace player_head
execute if score .left mtest matches 1 run scoreboard players set .n mtest 1
execute if score .n mtest matches 1 run summon marker 5 100 -50 {Tags:["mtest.leftover"]}
execute store success score .ok mtest unless entity @e[tag=myst.booth_part] unless entity @e[tag=myst.in_booth] unless entity @e[tag=myst.booth_taken] unless entity @e[tag=mtest.leftover]
function mtest:pass_if {name:"closing leaves nothing behind"}
