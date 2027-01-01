# Called at the center of the table when the current player uses a Hand Saw.
scoreboard players set .sawn buckshot.game 1
data modify entity @e[tag=buckshot.barrel,limit=1] transformation.scale[2] set value 0.35f
playsound minecraft:ui.stonecutter.take_result master @a[distance=..16] ~ ~ ~ 1 0.8
