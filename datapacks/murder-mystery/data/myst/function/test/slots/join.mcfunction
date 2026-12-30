# Called as each player when the slot test starts.
item replace entity @s hotbar.0 with minecraft:air
item replace entity @s hotbar.1 with minecraft:air
item replace entity @s hotbar.2 with minecraft:air
item replace entity @s hotbar.3 with minecraft:air
scoreboard players set @s myst.poison_ready 0
scoreboard players set @s myst.mimic_ready 0
scoreboard players set @s myst.message_until 0
execute store result score @s myst.slot run data get entity @s SelectedItemSlot
execute store result score @s myst.slot_since run time query gametime
tag @s add myst.slot_test
# Their current slot does nothing until they switch away and back.
tag @s add myst.slot_spent
