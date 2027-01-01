# Called after the game stops, while hider A was frozen.
function ftest:check_free {name:"stopping unfreezes everyone"}
execute unless entity @e[tag=freeze.player] unless entity @e[team=freeze.seeker] unless entity @e[team=freeze.hider] unless entity @e[tag=ftest.player,predicate=freeze:protected] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"stopping removes teams, tags and resistance"}
