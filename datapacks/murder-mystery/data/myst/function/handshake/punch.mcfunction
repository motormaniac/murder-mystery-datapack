# Called as a player at the moment they punch something, once per punch.
advancement revoke @s only myst:handshake/punch

# The game doesn't say who was hit, so find them. HurtTime is only 10 right after a hit.
tag @s add myst.tapper
execute as @e[tag=myst.character,nbt={HurtTime:10s}] run function myst:handshake/punch_check
tag @s remove myst.tapper
