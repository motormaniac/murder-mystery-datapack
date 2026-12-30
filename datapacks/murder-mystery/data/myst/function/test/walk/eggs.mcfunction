# Called by an admin in creative mode who wants to set up the walking test by clicking. Replaces hotbar slots 1 to 4.
# Each egg places a marker, which does the egg's job and then disappears.
item replace entity @s hotbar.0 with minecraft:allay_spawn_egg[item_name="Place waypoint",entity_data={id:"minecraft:marker",Tags:["myst.egg","myst.egg_waypoint"]}]
item replace entity @s hotbar.1 with minecraft:bee_spawn_egg[item_name="Select waypoint",entity_data={id:"minecraft:marker",Tags:["myst.egg","myst.egg_select"]}]
item replace entity @s hotbar.2 with minecraft:villager_spawn_egg[item_name="Spawn NPC",entity_data={id:"minecraft:marker",Tags:["myst.egg","myst.egg_npc"]}]
item replace entity @s hotbar.3 with minecraft:pig_spawn_egg[item_name="Delete waypoint or NPC",entity_data={id:"minecraft:marker",Tags:["myst.egg","myst.egg_delete"]}]
