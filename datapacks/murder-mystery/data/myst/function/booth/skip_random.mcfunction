# Called as a player who skipped a question where skipping chooses at random.
tag @e[tag=myst.choice,tag=myst.here] add myst.option
execute store result storage myst:booth random.picks int 1 run scoreboard players get @s myst.picks_needed
function myst:choice/random with storage myst:booth random
tag @e remove myst.option
tag @e[tag=myst.chosen] add myst.picked
tag @e remove myst.chosen
