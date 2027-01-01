# Called as a player who ran out of time. A full set of picks counts without confirming, and anything else is a skip.
execute store result score .picked myst if entity @e[tag=myst.choice,tag=myst.picked,tag=myst.here]
execute if score .picked myst = @s myst.picks_needed run return run function myst:booth/submit
function myst:booth/skip
