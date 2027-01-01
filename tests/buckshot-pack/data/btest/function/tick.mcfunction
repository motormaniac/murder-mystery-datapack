# Called every tick. Runs each step of the test at a set time. Mannequins stand in for players.
scoreboard objectives add btest dummy
scoreboard players add .time btest 1
execute if score .time btest matches 1 run forceload add -16 -16 15 15
execute if score .time btest matches 20 run function btest:build
execute if score .time btest matches 22 run function btest:check_build
# Real clicks: two players sit, then one clicks a button that isn't theirs, and then their own.
execute if score .time btest matches 24 run function btest:sit_two
execute if score .time btest matches 32 run function btest:click_wrong_player
execute if score .time btest matches 34 run function btest:check_wrong_player
execute if score .time btest matches 42 run function btest:click_start
execute if score .time btest matches 44 run function btest:check_start
# The rest skips every wait, so each part runs within one tick.
execute if score .time btest matches 50 run function btest:rounds
execute if score .time btest matches 52 run function btest:shots
execute if score .time btest matches 54 run function btest:items
execute if score .time btest matches 56 run function btest:stealing
execute if score .time btest matches 58 run function btest:four
execute if score .time btest matches 60 run function btest:leaving
execute if score .time btest matches 62 run function btest:random_loads
execute if score .time btest matches 64 run function btest:tiebreak
# A whole game of random clicks, with 4 players.
execute if score .time btest matches 70 run function btest:play/start
execute if score .time btest matches 71..199 run function btest:play/many
execute if score .time btest matches 200 run function btest:play/check
execute if score .time btest matches 202 run function btest:check_remove
execute if score .time btest matches 205 run say DONE
