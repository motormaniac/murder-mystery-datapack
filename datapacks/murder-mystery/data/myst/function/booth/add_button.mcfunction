# Called as a player being asked a question, where they stand in their booth. Adds Confirm or Skip above the heads.
# Takes its slot, which side it's on (1 is left, -1 is right), its tag and its name. Buttons use negative slots, because choices count up from 1.
$scoreboard players set .slot myst $(slot)
$scoreboard players set .x myst $(side)
scoreboard players operation .x myst *= .booth_button_side myst.global
scoreboard players operation .y myst = .booth_button_height myst.global
scoreboard players set .ten myst 10
scoreboard players operation .z myst = .booth_distance myst.global
scoreboard players operation .z myst *= .ten myst
scoreboard players operation .width myst = .booth_button_width myst.global
scoreboard players operation .height myst = .booth_button_tall myst.global
execute store result storage myst:booth place.x double 0.1 run scoreboard players get .x myst
execute store result storage myst:booth place.y double 0.1 run scoreboard players get .y myst
execute store result storage myst:booth place.z double 0.1 run scoreboard players get .z myst
$data modify storage myst:booth place merge value {tag:"$(tag)",name:"$(name)"}
function myst:booth/summon_button with storage myst:booth place
function myst:booth/add_hitbox
