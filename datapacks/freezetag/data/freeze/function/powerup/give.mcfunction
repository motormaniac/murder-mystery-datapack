# Called as and at each player when it's time for a powerup. Everyone gets their own random one.
loot give @s loot freeze:powerup
title @s actionbar "You got a powerup!"
playsound minecraft:entity.item.pickup player @s ~ ~ ~
