# Called as the color station's marker, at the center of its chest, once for each real item to give back.
summon minecraft:item ~ ~1 ~ {Tags:["myst.refund"],Item:{id:"minecraft:stone",count:1}}
data modify entity @n[type=minecraft:item,tag=myst.refund] Item set from storage myst:color items[0]
tag @e[type=minecraft:item,tag=myst.refund] remove myst.refund
data remove storage myst:color items[0]
execute if data storage myst:color items[0] run function myst:task/color/refund_next
