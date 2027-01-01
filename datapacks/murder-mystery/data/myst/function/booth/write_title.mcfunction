# Called as a player being asked a question, where they stand in their booth. Puts the instructions above the buttons.
execute store result storage myst:booth ask.picks int 1 run scoreboard players get @s myst.picks_needed
data modify storage myst:booth ask.help set value "Skip chooses nobody."
execute if score @s myst.skip_random matches 1 run data modify storage myst:booth ask.help set value "Skip chooses at random."

execute store result storage myst:booth ask.y double 0.1 run scoreboard players get .booth_title_height myst.global
execute store result storage myst:booth ask.z int 1 run scoreboard players get .booth_distance myst.global

execute if score @s myst.picks_needed matches 1.. run function myst:booth/summon_title with storage myst:booth ask
execute if score @s myst.picks_needed matches 0 run function myst:booth/summon_empty_title with storage myst:booth ask
