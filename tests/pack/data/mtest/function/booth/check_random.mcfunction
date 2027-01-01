# Called after skipping a question with random skips.
function mtest:booth/count_saved {tag:"mtest.p1",question:2}
execute store success score .ok mtest if score .n mtest matches 2 if entity @e[tag=mtest.p1,tag=myst.answered] unless entity @e[tag=myst.option] unless entity @e[tag=myst.chosen]
function mtest:pass_if {name:"skipping picks the right number at random and replaces old picks"}
