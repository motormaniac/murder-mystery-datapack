# Called as a player who isn't protected from punches, such as after joining or respawning.
# Punches still register, but deal no damage or knockback.
effect give @s minecraft:resistance infinite 4 true
attribute @s minecraft:knockback_resistance base set 2
