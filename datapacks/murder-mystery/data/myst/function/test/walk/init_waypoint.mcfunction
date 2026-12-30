# Called as and at a new waypoint. It has no connection if no waypoint is selected.
scoreboard players operation @s myst.waypoint = #last_waypoint myst
scoreboard players set @s myst.waypoint_parent 0
execute as @e[type=minecraft:marker,tag=myst.selected] run scoreboard players operation .parent myst = @s myst.waypoint
execute if entity @e[type=minecraft:marker,tag=myst.selected] run scoreboard players operation @s myst.waypoint_parent = .parent myst
tag @s add myst.waypoint
function myst:test/walk/select_this

function myst:test/walk/draw_label
