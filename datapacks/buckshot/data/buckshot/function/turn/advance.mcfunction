# Called to pass the turn to the next living player.
execute store result score .alive buckshot if entity @e[type=minecraft:marker,tag=buckshot.alive]
execute if score .alive buckshot matches ..1 run return run function buckshot:round/end
scoreboard players operation .seat buckshot = @e[tag=buckshot.active,limit=1] buckshot.seat
tag @e[tag=buckshot.active] remove buckshot.active
function buckshot:turn/find_next
function buckshot:turn/begin
