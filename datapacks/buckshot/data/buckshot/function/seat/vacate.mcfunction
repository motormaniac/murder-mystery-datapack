# Called as a seat whose player left or was offline too long.
tellraw @a[tag=buckshot.player] [{entity:"@s",nbt:"data.name",interpret:true},{text:" left the table",color:"gray"}]
tag @s remove buckshot.leaving
tag @s remove buckshot.taken
execute if score .playing buckshot.game matches 0 run return run function buckshot:lobby/draw

# The winner was already announced.
execute if score .wait buckshot.game matches 1.. if data storage buckshot:game {next:"game/finish"} run return 0

scoreboard players set @s buckshot.charges -1
execute store success score .was_active buckshot if entity @s[tag=buckshot.active]
tag @s remove buckshot.alive
function buckshot:seat/draw_plate
scoreboard players operation .seat buckshot = @s buckshot.seat
execute as @e[tag=buckshot.item] if score @s buckshot.seat = .seat buckshot run kill @s

# End the game if only one player is left. Otherwise carry on without them.
execute store result score .players buckshot if entity @e[type=minecraft:marker,tag=buckshot.taken]
execute if score .players buckshot matches ..1 run return run function buckshot:game/win_by_default
execute store result score .alive buckshot if entity @e[type=minecraft:marker,tag=buckshot.alive]
execute if score .was_active buckshot matches 0 if score .alive buckshot matches 2.. if score .wait buckshot.game matches 1.. run return 0
# The round may already be over, and is waiting for the next one.
execute if score .round_over buckshot.game matches 1 run return 0
function buckshot:panel/clear
scoreboard players set .pending buckshot.game 0
scoreboard players set .stealing buckshot.game 0
scoreboard players operation .wait buckshot.game = .turn_delay buckshot.global
data modify storage buckshot:game next set value "turn/end"
execute if score .was_active buckshot matches 0 if score .alive buckshot matches 2.. run data modify storage buckshot:game next set value "turn/continue"
