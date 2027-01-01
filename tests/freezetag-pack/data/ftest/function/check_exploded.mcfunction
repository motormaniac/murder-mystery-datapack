# Called after the creeper's fuse should have run out.
execute unless entity @e[type=creeper] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"the creeper explodes within 13 ticks"}
