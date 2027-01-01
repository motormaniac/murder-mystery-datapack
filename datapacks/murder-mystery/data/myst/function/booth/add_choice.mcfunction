# Called as each character that can be chosen, where the player stands in their booth. Works out where its head goes.
# Heads fill a grid from left to right, starting at the top. They're blocks, so they're always 1 block apart.
scoreboard players operation .capacity myst = .booth_columns myst.global
scoreboard players operation .capacity myst *= .booth_rows myst.global
execute if score .index myst >= .capacity myst run return 0

scoreboard players operation .row myst = .index myst
scoreboard players operation .row myst /= .booth_columns myst.global
scoreboard players operation .column myst = .index myst
scoreboard players operation .column myst %= .booth_columns myst.global

# Players face south, so left is positive.
scoreboard players set .two myst 2
scoreboard players operation .x myst = .booth_columns myst.global
scoreboard players operation .x myst /= .two myst
scoreboard players operation .x myst -= .column myst
scoreboard players operation .y myst = .booth_rows myst.global
scoreboard players remove .y myst 1
scoreboard players operation .y myst -= .row myst
execute store result storage myst:booth place.x int 1 run scoreboard players get .x myst
execute store result storage myst:booth place.y int 1 run scoreboard players get .y myst
execute store result storage myst:booth place.z int 1 run scoreboard players get .booth_distance myst.global

scoreboard players add .index myst 1
function myst:booth/place_choice with storage myst:booth place

# The click box needs tenths of a block. Players stand on a trapdoor, about 2 tenths above the blocks.
scoreboard players set .ten myst 10
scoreboard players operation .x myst *= .ten myst
scoreboard players operation .y myst *= .ten myst
scoreboard players remove .y myst 2
scoreboard players operation .z myst = .booth_distance myst.global
scoreboard players operation .z myst *= .ten myst
scoreboard players operation .slot myst = .index myst
scoreboard players operation .width myst = .booth_hitbox_width myst.global
scoreboard players operation .height myst = .booth_hitbox_height myst.global
function myst:booth/add_hitbox
