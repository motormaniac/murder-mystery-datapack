# Called as and at a seat that was hit with no charges left.
tag @s remove buckshot.alive
playsound minecraft:entity.wither.death master @a[distance=..16] ~ ~ ~ 0.4 1.6
particle minecraft:soul ~ ~1 ~ 0.3 0.5 0.3 0.03 25
tellraw @a[tag=buckshot.player] [{entity:"@s",nbt:"data.name",interpret:true},{text:" is dead",color:"dark_red",bold:true}]
scoreboard players operation .seat buckshot = @s buckshot.seat
execute as @e[tag=buckshot.item] if score @s buckshot.seat = .seat buckshot run kill @s
