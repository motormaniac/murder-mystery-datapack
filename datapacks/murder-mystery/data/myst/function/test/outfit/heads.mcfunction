# Called by an admin who wants to test player heads on every player and NPC, instead of leather helmets.
# Replaces any armor they're wearing.
function myst:test/outfit/start
execute as @e[tag=myst.dressed] run function myst:test/outfit/pick_head
