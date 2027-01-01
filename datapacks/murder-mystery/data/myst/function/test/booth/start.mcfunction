# Called by an admin who wants to try the booths. Asks every player three questions about the characters that exist.
function myst:test/booth/stop
execute if entity @e[type=minecraft:marker,tag=myst.booth_spot] run return run function myst:test/booth/begin

# Build them far away in the sky, then wait for the new markers to load.
execute positioned ~1000 200 ~ run function myst:booth/build
schedule function myst:test/booth/begin 1s
