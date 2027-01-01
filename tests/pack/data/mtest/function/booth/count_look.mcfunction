# Called as each character, to look up whether it was picked. Takes the question and both IDs.
$execute if score .$(q)_$(chooser)_$(choice) myst.picked_on = .round myst.global run tag @s add mtest.saved
execute if entity @s[tag=mtest.saved] run scoreboard players add .n mtest 1
