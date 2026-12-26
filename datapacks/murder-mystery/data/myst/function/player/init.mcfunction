# Give a new character (player or NPC) its ID
scoreboard players add #next_id myst.var 1
scoreboard players operation @s myst.id = #next_id myst.var
scoreboard players set @s myst.shakes 0
function myst:player/protect
