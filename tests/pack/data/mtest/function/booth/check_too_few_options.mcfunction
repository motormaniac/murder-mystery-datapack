# Called after confirming a question without enough options.
function mtest:booth/count_saved {tag:"mtest.p1",question:4}
execute store success score .ok mtest if score .n mtest matches 0 if entity @e[tag=mtest.p1,tag=myst.answered]
function mtest:pass_if {name:"too few options can only be confirmed, with no picks"}
