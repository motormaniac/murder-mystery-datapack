# Called by the server every tick.
execute as @e[type=minecraft:marker,tag=myst.color_station] at @s run function myst:task/color/station_tick

# Sweep taken UI items. Must run after every station has looked for its clicker.
clear @a *[custom_data~{myst_ui:{ui:1b}}]
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{myst_ui:{ui:1b}}] run kill @s
