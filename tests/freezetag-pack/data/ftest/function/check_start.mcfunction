# Called once the fake players have been in the game for a tick.
execute store result score .n ftest if entity @e[tag=ftest.player,team=freeze.hider]
execute if score .n ftest matches 3 if entity @e[tag=ftest.s,team=freeze.seeker] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone but the seeker is a hider"}
execute store result score .n ftest if entity @e[tag=ftest.player,predicate=freeze:protected]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone has full resistance"}
