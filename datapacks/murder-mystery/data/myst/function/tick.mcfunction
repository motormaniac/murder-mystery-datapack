# Called by the server every tick.
# Turn new players and NPCs into characters
execute as @a[tag=!myst.character] run function myst:character/init
execute as @e[type=minecraft:mannequin,tag=myst.npc,tag=!myst.character] run function myst:character/init

# Dying removes the effect, so keep checking for it.
execute as @e[tag=myst.character] unless predicate myst:punch_proof run function myst:character/punch_proof

# Only does anything during the outfit test.
execute as @e[tag=myst.dressed] at @s run function myst:test/outfit/move_name

execute store result score .now myst run time query gametime
execute as @e[tag=myst.npc] if score @s myst.reply_at <= .now myst at @s run function myst:npc/reply

execute as @e[tag=myst.in_booth] at @s run function myst:booth/tick

# Only do anything during the slot, walking and menu tests.
execute if entity @a[tag=myst.slot_test] run function myst:test/slots/tick
execute as @e[type=minecraft:marker,tag=myst.egg] at @s run function myst:test/walk/use_egg
execute as @e[tag=myst.walker] at @s run function myst:test/walk/tick
execute as @a[tag=myst.choosing] at @s run function myst:test/menu/player_tick
execute if entity @e[type=minecraft:marker,tag=myst.menu_chest] run function myst:test/menu/chest/tick
