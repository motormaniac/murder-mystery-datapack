# Called at a kit block that was just placed. Turns it into wool and puts a marker in it that tracks when it breaks.
scoreboard players set .found freeze 1
setblock ~ ~ ~ minecraft:white_wool
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function freeze:block/init
