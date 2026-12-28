# Called as the color station's marker, at the center of its chest, when a player takes the button.

# Find who took the button: cursor, inventory, offhand, or thrown.
execute as @a[distance=..8] if items entity @s player.cursor *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @a[distance=..8] if items entity @s container.* *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @a[distance=..8] if items entity @s weapon.offhand *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @e[type=minecraft:item,distance=..8] if items entity @s contents *[custom_data~{myst_ui:{button:1b}}] on origin run tag @s add myst.clicker

# Later tasks can hook completion in here.
execute as @p[tag=myst.clicker] at @s run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.5 1
tag @a remove myst.clicker

scoreboard players add @s myst.color 1
execute if score @s myst.color matches 3.. run scoreboard players set @s myst.color 0
function myst:task/color/repair
