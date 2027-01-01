# Called with a range the powerup timer should be in, and what is being checked.
$execute if score .next_powerup freeze.global matches $(range) run scoreboard players set .ok ftest 1
$function ftest:pass_if {name:"$(name)"}
