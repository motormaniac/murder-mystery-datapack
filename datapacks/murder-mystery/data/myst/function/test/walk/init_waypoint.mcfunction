# Called as and at a new waypoint. It has no connection if no waypoint is selected.
scoreboard players operation @s myst.waypoint = #last_waypoint myst
scoreboard players set @s myst.waypoint_parent 0
execute as @e[type=minecraft:marker,tag=myst.selected] run scoreboard players operation .parent myst = @s myst.waypoint
execute if entity @e[type=minecraft:marker,tag=myst.selected] run scoreboard players operation @s myst.waypoint_parent = .parent myst
tag @s add myst.waypoint
function myst:test/walk/select_this

execute store result storage myst:walk label.number int 1 run scoreboard players get @s myst.waypoint
execute store result storage myst:walk label.parent int 1 run scoreboard players get @s myst.waypoint_parent
function myst:test/walk/label with storage myst:walk label
