# Called a few ticks after the booths close.
execute store success score .ok mtest positioned 5 100 -50 if entity @e[tag=mtest.p1,distance=..0.1,y_rotation=89..91] positioned 9 100 -50 if entity @e[tag=mtest.p2,distance=..0.1]
function mtest:pass_if {name:"everyone returns to where they were, even after being offline"}
execute store success score .ok mtest unless entity @e[tag=myst.booth_part] unless entity @e[tag=myst.in_booth] unless entity @e[tag=myst.booth_taken]
function mtest:pass_if {name:"closing leaves nothing behind"}
