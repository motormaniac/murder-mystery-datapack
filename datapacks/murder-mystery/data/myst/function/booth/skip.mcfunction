# Called as a player who clicked Skip, or ran out of time without the right number of picks.
tag @e[tag=myst.choice,tag=myst.here] remove myst.picked
execute if score @s myst.skip_random matches 1 if score @s myst.picks_needed matches 1.. run function myst:booth/skip_random
function myst:booth/submit
