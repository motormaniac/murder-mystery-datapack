# Called when it's known who skips their next turn. .target buckshot is their seat.
function buckshot:panel/clear
scoreboard players set .pending buckshot.game 0
execute as @e[type=minecraft:marker,tag=buckshot.alive] if score @s buckshot.seat = .target buckshot at @s run function buckshot:item/skip_seat
scoreboard players operation .wait buckshot.game = .item_delay buckshot.global
data modify storage buckshot:game next set value "turn/continue"
