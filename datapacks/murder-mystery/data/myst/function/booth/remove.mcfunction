# Called by an admin to delete every booth.
function myst:booth/close_all
execute as @e[type=minecraft:marker,tag=myst.booth_spot] at @s run function myst:booth/remove_one
