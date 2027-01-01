# Called when the turn of a handcuffed or jammed player would start.
scoreboard players set @e[tag=buckshot.active] buckshot.skip 0
tellraw @a[tag=buckshot.player] [{entity:"@e[tag=buckshot.active]",nbt:"data.name",interpret:true},{text:" skips this turn",color:"gray"}]
execute at @e[tag=buckshot.active] run playsound minecraft:block.chain.break master @a[distance=..16] ~ ~ ~ 1 1
scoreboard players operation .wait buckshot.game = .turn_delay buckshot.global
data modify storage buckshot:game next set value "turn/advance"
