# Called at the center of the table when a blank is fired at the seat tagged buckshot.aimed.
playsound minecraft:block.dispenser.fail master @a[distance=..24] ~ ~ ~ 1 1.2
tellraw @a[tag=buckshot.player] {text:"Click. It was blank.",color:"gray"}
# Shooting yourself with a blank gives you another turn.
execute if entity @e[tag=buckshot.aimed,tag=buckshot.active] run data modify storage buckshot:game next set value "turn/continue"
