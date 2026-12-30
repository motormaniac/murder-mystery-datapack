# Called as and at a waypoint that becomes the start of the path, because the one before it is being deleted.
scoreboard players operation .parent myst = @s myst.waypoint
scoreboard players set @s myst.waypoint_parent 0
tag @s remove myst.child
execute at @s run function myst:test/walk/draw_label
