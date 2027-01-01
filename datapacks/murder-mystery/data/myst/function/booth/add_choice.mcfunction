# Called as each character that can be chosen, where the player stands in their booth. Works out where its copy goes.
# Choices fill rows from left to right. Each row is centered, and is higher and farther back than the last.
scoreboard players operation .row myst = .index myst
scoreboard players operation .row myst /= .booth_columns myst.global
scoreboard players operation .column myst = .index myst
scoreboard players operation .column myst %= .booth_columns myst.global

# How many choices are in this row.
scoreboard players operation .before myst = .row myst
scoreboard players operation .before myst *= .booth_columns myst.global
scoreboard players operation .in_row myst = .options myst
scoreboard players operation .in_row myst -= .before myst
scoreboard players operation .in_row myst < .booth_columns myst.global

# Twice the distance from the middle, so it stays a whole number.
scoreboard players set .minus_two myst -2
scoreboard players operation .x myst = .column myst
scoreboard players operation .x myst += .column myst
scoreboard players operation .x myst -= .in_row myst
scoreboard players add .x myst 1
scoreboard players operation .x myst *= .booth_column_gap myst.global
# Players face south, so left is positive.
scoreboard players operation .x myst /= .minus_two myst
execute store result storage myst:booth place.x double 0.1 run scoreboard players get .x myst

scoreboard players operation .y myst = .row myst
scoreboard players operation .y myst *= .booth_row_height myst.global
scoreboard players operation .y myst += .booth_first_row_height myst.global
execute store result storage myst:booth place.y double 0.1 run scoreboard players get .y myst
scoreboard players operation .z myst = .row myst
scoreboard players operation .z myst *= .booth_row_gap myst.global
scoreboard players operation .z myst += .booth_row_distance myst.global
execute store result storage myst:booth place.z double 0.1 run scoreboard players get .z myst
execute store result storage myst:booth place.label double 0.1 run scoreboard players get .booth_label_height myst.global

scoreboard players add .index myst 1
function myst:booth/place_choice with storage myst:booth place

scoreboard players operation .slot myst = .index myst
scoreboard players operation .width myst = .booth_hitbox_width myst.global
scoreboard players operation .height myst = .booth_hitbox_height myst.global
function myst:booth/add_hitbox
