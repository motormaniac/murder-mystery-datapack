# Called at the center of the table when the current player uses a Remote.
scoreboard players set .minus buckshot -1
scoreboard players operation .direction buckshot.game *= .minus buckshot
playsound minecraft:block.note_block.bit master @a[distance=..16] ~ ~ ~ 1 1.4
tellraw @a[tag=buckshot.player] {text:"The turn order is reversed",color:"gray"}
