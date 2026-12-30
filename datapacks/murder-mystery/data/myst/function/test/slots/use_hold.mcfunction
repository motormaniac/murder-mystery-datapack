# Called as and at a player who has stayed on Mimic's slot long enough to use it. Only they hear it.
tag @s add myst.slot_spent
scoreboard players operation @s myst.mimic_ready = .now myst
scoreboard players operation @s myst.mimic_ready += .test_ability_reset myst.global
tellraw @s "Mimic used"
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.5 1.5
