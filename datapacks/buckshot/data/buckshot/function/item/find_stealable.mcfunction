# Called to tag every item the current player could steal. Leaves out Adrenaline, and anything they couldn't use right now.
scoreboard players operation .seat buckshot = @e[tag=buckshot.active,limit=1] buckshot.seat
execute as @e[type=minecraft:item_display,tag=buckshot.item] unless score @s buckshot.seat = .seat buckshot unless score @s buckshot.type matches 8 run tag @s add buckshot.stealable
execute if score .sawn buckshot.game matches 1 run tag @e[tag=buckshot.stealable,scores={buckshot.type=4}] remove buckshot.stealable
execute if entity @e[tag=buckshot.alive,tag=!buckshot.active,scores={buckshot.skip=0}] run return 0
tag @e[tag=buckshot.stealable,scores={buckshot.type=5}] remove buckshot.stealable
tag @e[tag=buckshot.stealable,scores={buckshot.type=10}] remove buckshot.stealable
