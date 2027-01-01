# Called as a frozen hider who isn't being held in place, such as when they're frozen or after they respawn.
effect give @s minecraft:slowness infinite 255 true
# Slowness doesn't stop jumping, or being thrown by punches and wind charges.
attribute @s minecraft:jump_strength modifier add freeze:frozen -1 add_multiplied_total
attribute @s minecraft:knockback_resistance modifier add freeze:frozen 1 add_value
attribute @s minecraft:explosion_knockback_resistance modifier add freeze:frozen 1 add_value
