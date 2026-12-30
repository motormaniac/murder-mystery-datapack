# Called as and at a waypoint being deleted. Joins the waypoints around it, so the path stays in one piece.
scoreboard players operation .deleted myst = @s myst.waypoint
scoreboard players operation .parent myst = @s myst.waypoint_parent
execute as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint_parent = .deleted myst run tag @s add myst.child

# With nothing before it, one of the waypoints after it becomes the start.
execute if score .parent myst matches 0 as @e[type=minecraft:marker,tag=myst.child,limit=1] run function myst:test/walk/make_first
scoreboard players operation @e[type=minecraft:marker,tag=myst.child] myst.waypoint_parent = .parent myst
execute as @e[type=minecraft:marker,tag=myst.child] at @s run function myst:test/walk/draw_label
tag @e[type=minecraft:marker] remove myst.child

# NPCs that were here carry on from the waypoint it's now joined to.
execute as @e[tag=myst.walker] if score @s myst.walk_at = .deleted myst run scoreboard players operation @s myst.walk_at = .parent myst

execute if entity @s[tag=myst.selected] as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint = .parent myst run tag @s add myst.selected
kill @n[type=minecraft:text_display,tag=myst.waypoint_label,distance=..1]
