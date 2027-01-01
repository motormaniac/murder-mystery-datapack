# Called as and at the current player's seat. Copies each item that can be stolen to a floating grid, with a row for each opponent.
tag @s add buckshot.viewer
function buckshot:item/find_stealable
scoreboard players set .row buckshot 0
scoreboard players operation .from buckshot = @s buckshot.seat
function buckshot:item/draw_steal_row
tag @s remove buckshot.viewer
function buckshot:panel/add_steal_title
