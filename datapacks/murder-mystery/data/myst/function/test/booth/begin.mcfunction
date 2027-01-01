# Called once the booths exist, to ask every player the first question.
scoreboard players set .heads myst 0
execute as @e[tag=myst.npc] unless items entity @s armor.head * run function myst:test/booth/give_head

tag @a add myst.booth_test
scoreboard players set @a myst.test_step 1
execute as @a run function myst:test/booth/ask
schedule function myst:test/booth/tick 1t
