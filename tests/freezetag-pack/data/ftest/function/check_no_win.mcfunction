# Called while only some hiders are frozen.
execute if score .reset_in freeze.global matches 0 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"nobody wins while a hider is free"}
