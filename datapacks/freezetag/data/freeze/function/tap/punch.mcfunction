# Called as a player at the moment they punch something, once per punch.
advancement revoke @s only freeze:punch
execute unless score .running freeze.global matches 1 run return 0
# Taps do nothing between rounds.
execute if score .reset_in freeze.global matches 1.. run return 0

# The game doesn't say who was hit, so find them. HurtTime is only 10 right after a hit.
tag @s add freeze.tapper
execute as @e[tag=freeze.player,nbt={HurtTime:10s}] run function freeze:tap/punch_check
tag @s remove freeze.tapper
