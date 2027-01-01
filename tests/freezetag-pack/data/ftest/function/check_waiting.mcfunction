# Called just before the countdown ends, when it shows 1.
execute if score .reset_in freeze.global matches 1..19 if score .left freeze matches 1 if entity @e[tag=ftest.s,team=freeze.seeker] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"the new round waits for the whole countdown"}
