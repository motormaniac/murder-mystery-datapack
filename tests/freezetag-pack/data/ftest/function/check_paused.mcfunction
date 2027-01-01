# Called during the countdown, after the seeker taps a free hider C.
execute if entity @e[tag=ftest.c,tag=!freeze.frozen] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"taps do nothing during the countdown"}
