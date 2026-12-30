# Called where a select egg was used. Takes how close the waypoint must be, in blocks.
$execute unless entity @e[type=minecraft:marker,tag=myst.waypoint,distance=..$(reach)] run return run tellraw @p "No waypoint there"
function myst:test/walk/select
