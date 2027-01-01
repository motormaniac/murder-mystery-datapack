# Called as the seat someone just sat in.
tag @s add buckshot.taken
scoreboard players operation @s buckshot.sitter = .last_sitter buckshot.game
scoreboard players set @s buckshot.gone 0
scoreboard players set @s buckshot.wins 0
# Ignore the rest of a held click.
execute store result score @s buckshot.click_ready run time query gametime
scoreboard players operation @s buckshot.click_ready += .click_gap buckshot.global
