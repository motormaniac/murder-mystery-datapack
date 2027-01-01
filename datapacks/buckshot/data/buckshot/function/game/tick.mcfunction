# Called every tick during a game. Runs the next step once its wait is over.
execute if score .stealing buckshot.game matches 1.. if score .wait buckshot.game matches 0 run function buckshot:item/steal_tick
execute unless score .wait buckshot.game matches 1.. run return 0
scoreboard players remove .wait buckshot.game 1
execute if score .wait buckshot.game matches 0 run function buckshot:game/run_next with storage buckshot:game
