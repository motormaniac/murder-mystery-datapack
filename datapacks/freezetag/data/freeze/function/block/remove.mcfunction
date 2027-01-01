# Called as and at the marker in a placed block that should disappear. Nothing drops.
execute if block ~ ~ ~ #freeze:timed run setblock ~ ~ ~ minecraft:air
kill @s
