# Called where the player stands in their booth, for each choice and button. Adds the invisible box that detects clicks on it.
# The position and size of the choice or button are in .x, .y, .z, .width and .height myst, in tenths of a block.
# Phones can only tap things within about 3 blocks, so the box sits near the player, on the line from their eyes to the real thing.
# It's shrunk by the same amount, so from the player's view it covers the real thing exactly.
scoreboard players operation .hit_x myst = .x myst
scoreboard players operation .hit_x myst *= .booth_hitbox_percent myst.global
execute store result storage myst:booth box.x double 0.001 run scoreboard players get .hit_x myst
scoreboard players operation .hit_z myst = .z myst
scoreboard players operation .hit_z myst *= .booth_hitbox_percent myst.global
execute store result storage myst:booth box.z double 0.001 run scoreboard players get .hit_z myst

# Eyes are 1.62 blocks up, so shrink the height toward that instead of toward the feet.
scoreboard players set .ten myst 10
scoreboard players operation .hit_y myst = .y myst
scoreboard players operation .hit_y myst *= .ten myst
scoreboard players remove .hit_y myst 162
scoreboard players operation .hit_y myst *= .booth_hitbox_percent myst.global
scoreboard players add .hit_y myst 16200
execute store result storage myst:booth box.y double 0.0001 run scoreboard players get .hit_y myst

scoreboard players operation .hit_width myst = .width myst
scoreboard players operation .hit_width myst *= .booth_hitbox_percent myst.global
execute store result storage myst:booth box.width double 0.001 run scoreboard players get .hit_width myst
scoreboard players operation .hit_height myst = .height myst
scoreboard players operation .hit_height myst *= .booth_hitbox_percent myst.global
execute store result storage myst:booth box.height double 0.001 run scoreboard players get .hit_height myst
function myst:booth/summon_hitbox with storage myst:booth box
