# Called at the center of the table when the current player uses an Inverter.
execute store result score .live buckshot run data get storage buckshot:game shells[0].live
execute if score .live buckshot matches 1 run data modify storage buckshot:game shells[0].live set value 0b
execute if score .live buckshot matches 0 run data modify storage buckshot:game shells[0].live set value 1b
playsound minecraft:block.comparator.click master @a[distance=..16] ~ ~ ~ 1 1
