# Called as a player who needs a booth and isn't in one.
tag @e[type=minecraft:marker,tag=myst.booth_spot,tag=!myst.booth_taken,limit=1] add myst.booth_next
execute unless entity @e[type=minecraft:marker,tag=myst.booth_next] run return 0

execute as @e[type=minecraft:marker,tag=myst.booth_next] unless score @s myst.booth matches 1.. store result score @s myst.booth run scoreboard players add #last_booth myst 1
scoreboard players operation @s myst.booth = @e[type=minecraft:marker,tag=myst.booth_next] myst.booth
scoreboard players operation @s myst.booth_session = #booth_session myst
execute store result score @s myst.booth_end run time query gametime
scoreboard players operation @s myst.booth_end += .booth_time myst.global
scoreboard players set @s myst.click_ready 0

# Remember where they came from.
data modify storage myst:booth go set value {dimension:"minecraft:overworld"}
data modify storage myst:booth go.dimension set from entity @s Dimension
data modify storage myst:booth go.x set from entity @s Pos[0]
data modify storage myst:booth go.y set from entity @s Pos[1]
data modify storage myst:booth go.z set from entity @s Pos[2]
data modify storage myst:booth go.yaw set from entity @s Rotation[0]
data modify storage myst:booth go.pitch set from entity @s Rotation[1]
execute store result storage myst:booth user.id int 1 run scoreboard players get @s myst.id
function myst:booth/save_return with storage myst:booth user

tag @s add myst.in_booth
execute at @e[type=minecraft:marker,tag=myst.booth_next] run tp @s ~ ~ ~ 0 0
tag @e[type=minecraft:marker,tag=myst.booth_next] add myst.booth_taken
tag @e[type=minecraft:marker,tag=myst.booth_next] remove myst.booth_next
