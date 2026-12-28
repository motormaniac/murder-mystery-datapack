# Called by the server every tick.
execute as @a unless score @s myst.id matches 1.. run function myst:player/init

# Dying removes the effect, so keep checking for it.
execute as @a unless predicate myst:punch_proof run function myst:player/punch_proof
