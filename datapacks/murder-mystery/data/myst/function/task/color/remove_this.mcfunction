# Called as the color station's marker, at the center of its chest, when the station is being removed.
function myst:task/color/refund
data remove block ~ ~ ~ Items
setblock ~ ~ ~ minecraft:air
kill @s
