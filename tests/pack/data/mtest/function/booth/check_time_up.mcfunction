# Called after player 2 ran out of time without choosing.
function mtest:booth/count_saved {tag:"mtest.p2",question:2}
execute store success score .ok mtest if score .n mtest matches 3 if entity @e[tag=mtest.p2,tag=myst.answered]
function mtest:pass_if {name:"running out of time counts as a skip"}
