# Called by an admin who wants to check that every punch counts once.
# Shows how many times each character has been tapped, starting from 0.
scoreboard objectives remove myst.test_taps
scoreboard objectives add myst.test_taps dummy "Times tapped"
scoreboard objectives setdisplay sidebar myst.test_taps
scoreboard players set @e[tag=myst.character] myst.test_taps 0
execute as @e[tag=myst.character] run scoreboard players display name @s myst.test_taps {selector:"@s"}
scoreboard players set .test_taps myst.global 1
