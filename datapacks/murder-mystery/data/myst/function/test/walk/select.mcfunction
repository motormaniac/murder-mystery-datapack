# Called by an admin near a waypoint. The next waypoint placed will connect to this one, to make a branch.
execute as @n[type=minecraft:marker,tag=myst.waypoint] run function myst:test/walk/select_this
tellraw @s ["Selected waypoint ",{score:{name:"@n[type=minecraft:marker,tag=myst.selected]",objective:"myst.waypoint"}}]
