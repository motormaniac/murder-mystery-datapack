# Called as and at the seat of a player who uses Expired Medicine.
playsound minecraft:entity.generic.eat master @a[distance=..16] ~ ~ ~ 1 1
scoreboard players set .size buckshot 100
function buckshot:roll
execute if score .roll buckshot < .medicine_chance buckshot.global run scoreboard players operation .heal buckshot = .medicine_heal buckshot.global
execute if score .roll buckshot < .medicine_chance buckshot.global run tellraw @a[tag=buckshot.player] {text:"The medicine works",color:"green"}
execute if score .roll buckshot < .medicine_chance buckshot.global run return run function buckshot:seat/gain_charges
tellraw @a[tag=buckshot.player] {text:"The medicine was bad",color:"red"}
scoreboard players set .damage buckshot 1
function buckshot:seat/lose_charges
