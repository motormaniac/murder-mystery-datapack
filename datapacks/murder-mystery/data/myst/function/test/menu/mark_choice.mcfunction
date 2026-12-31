# Called when a checkbox was ticked. Takes its number and the ID of the player choosing.
$scoreboard players operation .choice myst = .$(player)_$(number) myst.option
execute as @e[tag=myst.character] if score @s myst.id = .choice myst run tag @s add myst.choice
