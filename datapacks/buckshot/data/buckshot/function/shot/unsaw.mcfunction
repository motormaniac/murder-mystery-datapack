# Called when the current shell is fired or ejected.
scoreboard players set .sawn buckshot.game 0
data modify entity @e[tag=buckshot.barrel,limit=1] transformation.scale[2] set value 0.7f
