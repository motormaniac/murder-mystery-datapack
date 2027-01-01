# Called as a seat that heals. .heal buckshot is how many charges it gains, up to the round's maximum.
scoreboard players operation @s buckshot.charges += .heal buckshot
scoreboard players operation @s buckshot.charges < .max_charges buckshot.game
function buckshot:seat/draw_plate
