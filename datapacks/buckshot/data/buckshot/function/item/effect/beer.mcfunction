# Called at the center of the table when the current player uses a Beer. Everyone sees the shell.
execute store result score .live buckshot run data get storage buckshot:game shells[0].live
data remove storage buckshot:game shells[0]
function buckshot:shot/unsaw
playsound minecraft:entity.generic.drink master @a[distance=..16] ~ ~ ~ 1 1
execute if score .live buckshot matches 1 run tellraw @a[tag=buckshot.player] {text:"A live shell is ejected",color:"red"}
execute if score .live buckshot matches 0 run tellraw @a[tag=buckshot.player] {text:"A blank is ejected",color:"gray"}
