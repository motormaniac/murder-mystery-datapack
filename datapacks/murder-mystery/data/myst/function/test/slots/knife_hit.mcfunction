# Called as and at a player who hit a character with the knife. That character is tagged myst.tapped.
title @s actionbar ["You stabbed ",{selector:"@e[tag=myst.tapped]"}]
function myst:character/hold_message
playsound minecraft:entity.player.attack.crit master @a ~ ~ ~ 1 1
tag @e remove myst.tapped
