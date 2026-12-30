# Called by an admin, or where a waypoint egg was used, where NPCs should be able to walk. Connects the new waypoint to the selected one, then selects it.
scoreboard players add #last_waypoint myst 1
execute align xz positioned ~0.5 ~ ~0.5 summon minecraft:marker run function myst:test/walk/init_waypoint
