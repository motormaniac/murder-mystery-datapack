# Called as each taken seat when a round starts.
tag @s add buckshot.alive
scoreboard players operation @s buckshot.charges = .max_charges buckshot.game
scoreboard players set @s buckshot.skip 0
function buckshot:seat/draw_plate
