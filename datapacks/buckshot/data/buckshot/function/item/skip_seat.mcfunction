# Called as and at the seat that will skip its next turn.
scoreboard players set @s buckshot.skip 1
playsound minecraft:block.chain.place master @a[distance=..16] ~ ~ ~ 1 1
tellraw @a[tag=buckshot.player] [{entity:"@s",nbt:"data.name",interpret:true},{text:" will skip their next turn",color:"gray"}]
