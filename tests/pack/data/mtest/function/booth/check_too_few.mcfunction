# Called after confirming with 1 of 3 picks.
execute store success score .ok mtest if entity @e[tag=mtest.p1,tag=!myst.answered] if entity @e[tag=mtest.ca,tag=myst.picked]
function mtest:pass_if {name:"confirming with the wrong number is refused and keeps the picks"}
