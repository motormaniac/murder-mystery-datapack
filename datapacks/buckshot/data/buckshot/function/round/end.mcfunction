# Called when at most one player is alive.
scoreboard players set .round_over buckshot.game 1
function buckshot:panel/clear
kill @e[tag=buckshot.shell]
execute as @e[type=minecraft:marker,tag=buckshot.alive] run function buckshot:round/win
scoreboard players operation .wait buckshot.game = .win_delay buckshot.global
data modify storage buckshot:game next set value "round/next"
