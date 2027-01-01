# Called after everyone has seen the shells. Loads them.
kill @e[tag=buckshot.shell]
execute as @a[tag=buckshot.player] at @s run playsound minecraft:item.crossbow.loading_end master @s ~ ~ ~ 1 0.7
scoreboard players operation .wait buckshot.game = .load_delay buckshot.global
data modify storage buckshot:game next set value "turn/advance"
execute if score .first_turn buckshot.game matches 1 run data modify storage buckshot:game next set value "turn/begin"
scoreboard players set .first_turn buckshot.game 0
