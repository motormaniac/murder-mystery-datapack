# Called as and at each player in the slot test, every tick.
execute store result score .slot myst run data get entity @s SelectedItemSlot
execute unless score .slot myst = @s myst.slot run function myst:test/slots/switch

# How long they've been on this slot
scoreboard players operation .held myst = .now myst
scoreboard players operation .held myst -= @s myst.slot_since

execute if score @s myst.slot matches 2 unless entity @s[tag=myst.armed] unless entity @s[tag=myst.slot_spent] if score @s myst.poison_ready <= .now myst if score .held myst >= .arm_time myst.global run function myst:test/slots/arm
execute if score @s myst.slot matches 3 unless entity @s[tag=myst.slot_spent] if score @s myst.mimic_ready <= .now myst if score .held myst >= .hold_time myst.global run function myst:test/slots/use_hold

execute if score @s myst.message_until <= .now myst run function myst:test/slots/draw
