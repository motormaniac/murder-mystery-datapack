# Called as and at the waypoint or NPC being deleted.
execute if entity @s[tag=myst.waypoint] run function myst:test/walk/disconnect
execute if entity @s[tag=myst.npc] run function myst:test/walk/delete_name
kill @s
