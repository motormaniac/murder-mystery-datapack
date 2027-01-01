# Called every tick. Runs each step of the booth test, then the head test, at a set time. Mannequins stand in for players.
scoreboard objectives add mtest dummy
scoreboard players add .time mtest 1
execute if score .time mtest matches 1 run function mtest:booth/build
execute if score .time mtest matches 20 run function mtest:booth/spawn
execute if score .time mtest matches 22 run function mtest:booth/ask
execute if score .time mtest matches 25 run function mtest:booth/check_ask
# Click with less than the gap between clicks, then after it.
execute if score .time mtest matches 30 run function mtest:booth/click_a
execute if score .time mtest matches 32 run function mtest:booth/click_a
execute if score .time mtest matches 34 run function mtest:booth/check_one_pick
execute if score .time mtest matches 45 run function mtest:booth/click_a
execute if score .time mtest matches 47 run function mtest:booth/check_undo
execute if score .time mtest matches 55 run function mtest:booth/click_a
execute if score .time mtest matches 65 run function mtest:booth/click_confirm
execute if score .time mtest matches 67 run function mtest:booth/check_too_few
execute if score .time mtest matches 75 run function mtest:booth/click_b
execute if score .time mtest matches 85 run function mtest:booth/click_c
execute if score .time mtest matches 95 run function mtest:booth/click_confirm
execute if score .time mtest matches 97 run function mtest:booth/check_saved
# Second question for player 1, skipped at random. Player 2 runs out of time.
execute if score .time mtest matches 100 run function mtest:booth/ask_again
execute if score .time mtest matches 105 run function mtest:booth/click_skip
execute if score .time mtest matches 107 run function mtest:booth/check_random
execute if score .time mtest matches 110 run scoreboard players set @e[tag=mtest.p2] myst.booth_end 0
execute if score .time mtest matches 112 run function mtest:booth/check_time_up
# Voting: skipping picks nobody. Then a question with too few options.
execute if score .time mtest matches 115 run function mtest:booth/ask_vote
execute if score .time mtest matches 120 run function mtest:booth/click_skip
execute if score .time mtest matches 122 run function mtest:booth/check_vote_skip
execute if score .time mtest matches 125 run function mtest:booth/ask_too_few
execute if score .time mtest matches 130 run function mtest:booth/click_confirm
execute if score .time mtest matches 132 run function mtest:booth/check_too_few_options
# Every choice and button has to be reachable by aiming.
execute if score .time mtest matches 135 run function mtest:booth/ask_all
execute if score .time mtest matches 140..179 run function mtest:booth/sweep
execute if score .time mtest matches 180 run function mtest:booth/check_sweep
execute if score .time mtest matches 185 as @e[tag=mtest.p1] at @s run tp @s ~5 ~ ~2
execute if score .time mtest matches 187 run function mtest:booth/check_leash
execute if score .time mtest matches 190 run function mtest:booth/close
execute if score .time mtest matches 193 run function mtest:booth/check_close
execute if score .time mtest matches 195 run function mtest:booth/check_choice
# The head test, once the booth test is finished with the characters.
execute if score .time mtest matches 200 run function myst:test/outfit/heads
execute if score .time mtest matches 203 run function mtest:outfit/check_heads
execute if score .time mtest matches 205 run function myst:test/outfit/stop
execute if score .time mtest matches 207 run function mtest:outfit/check_stop
execute if score .time mtest matches 210 run say DONE
