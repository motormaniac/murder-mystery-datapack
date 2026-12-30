# Called as a character that isn't protected from punches, such as after joining, respawning or spawning in.
# Punches still register, but deal no damage or knockback.
effect give @s minecraft:resistance infinite 4 true
attribute @s minecraft:knockback_resistance base set 2
