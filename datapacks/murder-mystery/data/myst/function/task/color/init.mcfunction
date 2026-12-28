# Called as a newly placed color station's marker, at the center of its chest.
tag @s add myst.color_station
scoreboard players set @s myst.color 0
function myst:task/color/draw
