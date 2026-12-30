# Called as and at the marker placed by one of the walking test's spawn eggs.
execute if entity @s[tag=myst.egg_waypoint] run function myst:test/walk/waypoint
execute if entity @s[tag=myst.egg_npc] run function myst:test/walk/spawn_npc

execute store result storage myst:walk egg.reach int 1 run scoreboard players get .egg_reach myst.global
execute if entity @s[tag=myst.egg_select] run function myst:test/walk/select_near with storage myst:walk egg
execute if entity @s[tag=myst.egg_delete] run function myst:test/walk/delete_near with storage myst:walk egg
kill @s
