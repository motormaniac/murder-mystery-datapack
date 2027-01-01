# Called by the server every tick.
execute unless entity @e[type=minecraft:marker,tag=buckshot.table] run return 0
execute as @e[type=minecraft:marker,tag=buckshot.table] unless score @s buckshot.build = .build buckshot.game at @s run kill @e[tag=buckshot.part,distance=..6]
# Parts of the table can load at different times. Wait for all of it.
execute store result score .seats buckshot if entity @e[type=minecraft:marker,tag=buckshot.seat_spot]
execute unless score .seats buckshot matches 4 run return 0
execute store result score .now buckshot run time query gametime

execute as @e[tag=buckshot.player] run function buckshot:player/tick
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot,tag=buckshot.taken] run function buckshot:player/check_gone

scoreboard players set .clicked buckshot 0
execute as @e[type=minecraft:interaction,tag=buckshot.box] if data entity @s attack run function buckshot:click/read {kind:"attack",relation:"attacker"}
execute as @e[type=minecraft:interaction,tag=buckshot.box] if data entity @s interaction run function buckshot:click/read {kind:"interaction",relation:"target"}

execute if score .playing buckshot.game matches 1 run function buckshot:game/tick
