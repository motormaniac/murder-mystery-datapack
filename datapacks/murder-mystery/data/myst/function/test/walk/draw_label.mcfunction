# Called as and at a waypoint that is new, or now connects to a different one.
kill @n[type=minecraft:text_display,tag=myst.waypoint_label,distance=..1]
execute store result storage myst:walk label.number int 1 run scoreboard players get @s myst.waypoint
execute store result storage myst:walk label.parent int 1 run scoreboard players get @s myst.waypoint_parent
function myst:test/walk/label with storage myst:walk label
