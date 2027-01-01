# Called after the game stops, during the countdown to a new round.
function ftest:check_free {name:"stopping unfreezes everyone"}
execute if score .reset_in freeze.global matches 0 unless entity @e[tag=freeze.frozen] unless entity @e[tag=freeze.player] unless entity @e[team=freeze.seeker] unless entity @e[team=freeze.hider] unless entity @e[tag=ftest.player,predicate=freeze:protected] unless entity @e[tag=ftest.player,predicate=freeze:night_vision] unless entity @e[tag=ftest.player,predicate=freeze:saturation] unless entity @e[tag=ftest.player,predicate=freeze:invisible] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"stopping removes teams, tags and effects"}
