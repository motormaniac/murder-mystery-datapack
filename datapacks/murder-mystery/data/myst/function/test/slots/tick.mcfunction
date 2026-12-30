# Called by the server every tick while the slot test is running.
execute as @a[tag=myst.slot_test] at @s run function myst:test/slots/player_tick

# The knife can't be dropped. Its owner gets it back the next time they switch slots.
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{myst:{knife:1b}}] run kill @s
