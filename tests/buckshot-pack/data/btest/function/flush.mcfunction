# Called to skip every wait until the game needs a click.
execute unless score .wait buckshot.game matches 1.. run return 0
scoreboard players set .wait buckshot.game 0
function buckshot:game/run_next with storage buckshot:game
function btest:flush
