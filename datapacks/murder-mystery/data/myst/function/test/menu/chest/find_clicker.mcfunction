# Called at a menu chest that was just clicked. The character being checked is tagged myst.choice. Takes their ID.
# The clicked item is on the player's cursor, or in their inventory or offhand.
$execute as @a if items entity @s player.cursor *[custom_data~{myst:{pick:$(id)}}] run tag @s add myst.clicker
$execute as @a if items entity @s container.* *[custom_data~{myst:{pick:$(id)}}] run tag @s add myst.clicker
$execute as @a if items entity @s weapon.offhand *[custom_data~{myst:{pick:$(id)}}] run tag @s add myst.clicker
execute as @a[tag=myst.clicker] at @s run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.5 1
tellraw @a[tag=myst.clicker] ["You picked ",{selector:"@e[tag=myst.choice]"}]
tag @a remove myst.clicker
