# Called as a seat whenever its player, charges or wins change. Updates the text in front of it.
tag @s add buckshot.shown_seat
data modify storage buckshot:text bolts set value {text:""}
execute if score .playing buckshot.game matches 1 run function buckshot:seat/draw_charges
execute as @e[type=minecraft:text_display,tag=buckshot.plate] if score @s buckshot.seat = @e[tag=buckshot.shown_seat,limit=1] buckshot.seat run function buckshot:seat/write_plate
tag @s remove buckshot.shown_seat
