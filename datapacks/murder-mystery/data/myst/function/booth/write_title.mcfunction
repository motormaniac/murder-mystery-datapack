# Called as a player being asked a question, where they stand in their booth. Puts the instructions above the last row of choices.
execute store result storage myst:booth ask.picks int 1 run scoreboard players get @s myst.picks_needed
data modify storage myst:booth ask.help set value "Skip chooses nobody."
execute if score @s myst.skip_random matches 1 run data modify storage myst:booth ask.help set value "Skip chooses at random."

scoreboard players operation .last_row myst = .options myst
scoreboard players remove .last_row myst 1
scoreboard players operation .last_row myst /= .booth_columns myst.global
execute if score .options myst matches 0 run scoreboard players set .last_row myst 0
scoreboard players operation .y myst = .last_row myst
scoreboard players operation .y myst *= .booth_row_height myst.global
scoreboard players operation .y myst += .booth_first_row_height myst.global
scoreboard players operation .y myst += .booth_title_height myst.global
execute store result storage myst:booth ask.y double 0.1 run scoreboard players get .y myst
scoreboard players operation .z myst = .last_row myst
scoreboard players operation .z myst *= .booth_row_gap myst.global
scoreboard players operation .z myst += .booth_row_distance myst.global
execute store result storage myst:booth ask.z double 0.1 run scoreboard players get .z myst

execute if score @s myst.picks_needed matches 1.. run function myst:booth/summon_title with storage myst:booth ask
execute if score @s myst.picks_needed matches 0 run function myst:booth/summon_empty_title with storage myst:booth ask
