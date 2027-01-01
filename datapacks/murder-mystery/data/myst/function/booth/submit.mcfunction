# Called as a player whose answer is final. Saves the picks for the character they're choosing for, then empties the booth.
execute store result storage myst:booth answer.question int 1 run scoreboard players get @s myst.question
execute store result storage myst:booth answer.chooser int 1 run scoreboard players get @s myst.chooser
execute store result storage myst:booth answer.picks int 1 if entity @e[tag=myst.choice,tag=myst.picked,tag=myst.here]
tag @e[tag=myst.choice,tag=myst.picked,tag=myst.here] add myst.chosen
function myst:choice/save with storage myst:booth answer

function myst:booth/clear
scoreboard players reset @s myst.chooser
tag @s add myst.answered
execute at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.5 1
