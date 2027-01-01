# Called once the booths exist, to ask every player the first question.
tag @a add myst.booth_test
scoreboard players set @a myst.test_step 1
execute as @a run function myst:test/booth/ask
schedule function myst:test/booth/tick 1t
