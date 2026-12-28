# Called as the color station's marker, at the center of its chest, every tick.
execute unless loaded ~ ~ ~ run return 0
execute unless block ~ ~ ~ minecraft:chest run return run kill @s

# Button missing: it was clicked.
execute unless items block ~ ~ ~ container.13 *[custom_data~{myst_ui:{button:1b}}] run return run function myst:task/color/click

# A pane is missing: repair without changing the color.
execute store result score .count myst if items block ~ ~ ~ container.* *[custom_data~{myst_ui:{ui:1b}}]
execute unless score .count myst matches 27 run function myst:task/color/repair
