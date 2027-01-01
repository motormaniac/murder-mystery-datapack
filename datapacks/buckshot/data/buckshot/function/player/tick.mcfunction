# Called as each player at the table, every tick.
tag @s add buckshot.self
execute as @e[type=minecraft:marker,tag=buckshot.taken] if score @s buckshot.sitter = @e[tag=buckshot.self,limit=1] buckshot.sitter run tag @s add buckshot.mine
tag @s remove buckshot.self
# They lost their seat while they were offline.
execute unless entity @e[tag=buckshot.mine] run return run function buckshot:player/forget

scoreboard players set @e[tag=buckshot.mine] buckshot.gone 0
execute store result storage buckshot:text leash.blocks double 0.1 run scoreboard players get .leash buckshot.global
execute at @e[tag=buckshot.mine] run function buckshot:player/leash with storage buckshot:text leash
execute if score .playing buckshot.game matches 1 if score .wait buckshot.game matches 0 if entity @e[tag=buckshot.mine,tag=buckshot.active] at @s run function buckshot:player/aim
tag @e[tag=buckshot.mine] remove buckshot.mine

execute if predicate buckshot:sneaking run scoreboard players add @s buckshot.sneak 1
execute unless predicate buckshot:sneaking run scoreboard players set @s buckshot.sneak 0
execute if score @s buckshot.sneak >= .sneak_time buckshot.global run function buckshot:player/leave
