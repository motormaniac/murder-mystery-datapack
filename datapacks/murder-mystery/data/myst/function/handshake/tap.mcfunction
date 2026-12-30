# Called when one character taps another. They are tagged myst.tapper and myst.tapped.
execute store result storage myst:handshake pair.tapper int 1 run scoreboard players get @e[tag=myst.tapper,limit=1] myst.id
execute store result storage myst:handshake pair.tapped int 1 run scoreboard players get @e[tag=myst.tapped,limit=1] myst.id
function myst:handshake/resolve with storage myst:handshake pair

tag @e remove myst.tapper
tag @e remove myst.tapped
