# Called as and at the marker in a placed block when its time runs out.
particle minecraft:block{block_state:"minecraft:red_wool"} ~ ~ ~ 0.3 0.3 0.3 0 20
playsound minecraft:block.wool.break block @a ~ ~ ~
function freeze:block/remove
