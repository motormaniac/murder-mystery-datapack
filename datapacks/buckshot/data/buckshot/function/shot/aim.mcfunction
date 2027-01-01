# Called when the current player picks who to shoot. .target buckshot is the seat, or 0 for themselves.
function buckshot:panel/clear
execute if score .target buckshot matches 0 run scoreboard players operation .target buckshot = @e[tag=buckshot.active,limit=1] buckshot.seat
scoreboard players operation .target buckshot.game = .target buckshot
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot] if score @s buckshot.seat = .target buckshot.game run tag @s add buckshot.aimed
execute as @e[tag=buckshot.gun] at @e[type=minecraft:marker,tag=buckshot.table] positioned ~ ~1.35 ~ facing entity @e[tag=buckshot.aimed,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
execute if entity @e[tag=buckshot.aimed,tag=buckshot.active] run tellraw @a[tag=buckshot.player] [{entity:"@e[tag=buckshot.active]",nbt:"data.name",interpret:true},{text:" aims at themselves...",color:"gray"}]
execute unless entity @e[tag=buckshot.aimed,tag=buckshot.active] run tellraw @a[tag=buckshot.player] [{entity:"@e[tag=buckshot.active]",nbt:"data.name",interpret:true},{text:" aims at ",color:"gray"},{entity:"@e[tag=buckshot.aimed]",nbt:"data.name",interpret:true},{text:"...",color:"gray"}]
tag @e[tag=buckshot.aimed] remove buckshot.aimed
execute at @e[type=minecraft:marker,tag=buckshot.table] run playsound minecraft:item.crossbow.loading_middle master @a[distance=..16] ~ ~ ~ 1 0.6
scoreboard players operation .wait buckshot.game = .aim_delay buckshot.global
data modify storage buckshot:game next set value "shot/fire"
