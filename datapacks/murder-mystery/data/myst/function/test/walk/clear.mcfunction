# Called by an admin to stop the walking test and delete every waypoint.
function myst:test/walk/stop
kill @e[type=minecraft:marker,tag=myst.waypoint]
kill @e[type=minecraft:text_display,tag=myst.waypoint_label]
scoreboard players reset #last_waypoint myst
