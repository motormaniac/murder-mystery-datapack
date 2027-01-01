# Called after aiming at all 13 choices and both buttons.
execute store result score .n mtest if entity @e[tag=mtest.reached]
execute store success score .ok mtest if score .n mtest matches 15
function mtest:pass_if {name:"all 13 choices and both buttons can be aimed at"}
