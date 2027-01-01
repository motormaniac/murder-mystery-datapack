# Called after a third click on NPC A.
execute store success score .ok mtest unless entity @e[tag=myst.picked]
function mtest:pass_if {name:"punching again unticks"}
