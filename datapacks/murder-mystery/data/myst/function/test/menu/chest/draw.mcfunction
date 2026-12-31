# Called at a menu chest whose items need to be placed. Fills it with blank panes, then adds the characters.
item fill block ~ ~ ~ container.* with minecraft:gray_stained_glass_pane[custom_data={myst:{menu:1b}},tooltip_display={hide_tooltip:true}]
data modify storage myst:menu colors set value [13637656,2111696,16769056,1077272,16777215,7870640,16744448,1624280,16744640,7401504,6830096,1052688]
scoreboard players set .count myst 0
execute as @e[tag=myst.character] run function myst:test/menu/chest/add_icon
