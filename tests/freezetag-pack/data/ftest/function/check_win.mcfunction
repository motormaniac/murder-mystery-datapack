# Called a few ticks after the last hider is frozen.
execute if score .reset_in freeze.global matches 90..99 if score .left freeze matches 5 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"freezing every hider starts a countdown from 5"}
tag @e[tag=ftest.s] add ftest.old
execute unless entity @e[tag=freeze.frozen] unless entity @e[tag=ftest.player,predicate=freeze:held] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"winning unfreezes everyone right away"}
