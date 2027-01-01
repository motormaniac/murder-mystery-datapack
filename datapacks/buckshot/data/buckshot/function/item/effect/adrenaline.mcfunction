# Called when the current player uses Adrenaline. Shows everything they can steal.
scoreboard players set .wait buckshot.game 0
scoreboard players operation .stealing buckshot.game = .steal_time buckshot.global
execute as @e[tag=buckshot.active] at @s run playsound minecraft:entity.player.breath master @a[distance=..16] ~ ~ ~ 1 1.3
execute as @e[tag=buckshot.active] at @s run function buckshot:item/draw_steal
