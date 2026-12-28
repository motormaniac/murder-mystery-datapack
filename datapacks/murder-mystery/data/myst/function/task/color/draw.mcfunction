# Called as the color station's marker, at the center of its chest, when its buttons and panes need to be placed.
item fill block ~ ~ ~ container.* with minecraft:gray_stained_glass_pane[custom_data={myst_ui:{ui:1b}},tooltip_display={hide_tooltip:true}]
execute if score @s myst.color matches 0 run item replace block ~ ~ ~ container.13 with minecraft:red_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Red",max_stack_size=1]
execute if score @s myst.color matches 1 run item replace block ~ ~ ~ container.13 with minecraft:yellow_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Yellow",max_stack_size=1]
execute if score @s myst.color matches 2 run item replace block ~ ~ ~ container.13 with minecraft:lime_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Lime",max_stack_size=1]
