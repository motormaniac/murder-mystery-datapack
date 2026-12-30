# Called as a player whose tap ability was armed when they tapped. The other character is tagged myst.tapped.
tag @s remove myst.armed
tag @s add myst.slot_spent
execute store result score @s myst.poison_ready run time query gametime
scoreboard players operation @s myst.poison_ready += .test_ability_reset myst.global
tellraw @s ["Poison Tap used on ",{selector:"@e[tag=myst.tapped]"}]
