# Called as and at a seat that was hit or poisoned. .damage buckshot is how many charges it loses.
scoreboard players operation @s buckshot.charges -= .damage buckshot
execute if score @s buckshot.charges matches ..-2 run scoreboard players set @s buckshot.charges -1
particle minecraft:block{block_state:"minecraft:redstone_block"} ~ ~1.3 ~ 0.2 0.3 0.2 0.1 40
playsound minecraft:entity.player.hurt master @a[distance=..16] ~ ~ ~ 1 1
execute if score @s buckshot.charges matches -1 run function buckshot:seat/die
execute if score @s buckshot.charges matches 0 if score .rules buckshot.game matches 3 run tellraw @a[tag=buckshot.player] [{entity:"@s",nbt:"data.name",interpret:true},{text:"'s defibrillator is cut. Cigarettes won't work for them, and the next hit kills.",color:"red"}]
function buckshot:seat/draw_plate
