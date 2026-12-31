# Called when a list or grid menu is being built. The names are in the options list.
data modify storage myst:menu dialog.actions set from storage myst:menu options
data modify storage myst:menu dialog.actions append value {label:"Skip",action:{type:"minecraft:run_command",command:"trigger myst.pick set -1"}}
execute if score .menu_layout myst.global matches 2 store result storage myst:menu dialog.columns int 1 run scoreboard players get .menu_columns myst.global
# Narrower buttons, so several fit in a row.
execute if score .menu_layout myst.global matches 2 run data modify storage myst:menu dialog.actions[].width set value 90
