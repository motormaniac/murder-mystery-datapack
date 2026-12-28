# Called as a player at the moment another player punches them, once per punch.
advancement revoke @s only myst:handshake/tapped

tag @s add myst.tapped
execute on attacker run tag @s add myst.tapper
execute store result storage myst:handshake pair.tapped int 1 run scoreboard players get @s myst.id
execute on attacker store result storage myst:handshake pair.tapper int 1 run scoreboard players get @s myst.id
function myst:handshake/resolve with storage myst:handshake pair

tag @a remove myst.tapped
tag @a remove myst.tapper
