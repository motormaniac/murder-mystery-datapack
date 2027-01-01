# Called after confirming with A, B and C picked.
function mtest:booth/count_saved {tag:"mtest.p1",question:2}
execute store success score .ok mtest if score .n mtest matches 3 if entity @e[tag=mtest.a,tag=mtest.saved] if entity @e[tag=mtest.b,tag=mtest.saved] if entity @e[tag=mtest.c,tag=mtest.saved] if entity @e[tag=mtest.p1,tag=myst.answered]
function mtest:pass_if {name:"confirming saves exactly the 3 picks"}
function mtest:booth/count_saved {tag:"mtest.p2",question:2}
execute store success score .ok mtest if score .n mtest matches 0 if entity @e[tag=mtest.p2,tag=!myst.answered]
function mtest:pass_if {name:"another player's booth is unaffected"}
scoreboard players add .round myst.global 1
function mtest:booth/count_saved {tag:"mtest.p1",question:2}
execute store success score .ok mtest if score .n mtest matches 0
function mtest:pass_if {name:"picks don't carry into the next round"}
scoreboard players remove .round myst.global 1
