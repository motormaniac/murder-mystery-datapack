# Called after skipping a vote.
function mtest:booth/count_saved {tag:"mtest.a",question:3}
execute store success score .ok mtest if score .n mtest matches 0 if entity @e[tag=mtest.p1,tag=myst.answered]
function mtest:pass_if {name:"skipping a vote picks nobody"}
