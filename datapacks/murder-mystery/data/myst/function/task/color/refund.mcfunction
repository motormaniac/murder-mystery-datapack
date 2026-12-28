# Called as the color station's marker, at the center of its chest, before its items are cleared.

# Copy the chest, drop our own UI items from the copy, and return the rest.
data modify storage myst:color items set value []
data modify storage myst:color items set from block ~ ~ ~ Items
data remove storage myst:color items[{components:{"minecraft:custom_data":{myst_ui:{ui:1b}}}}]
execute if data storage myst:color items[0] run function myst:task/color/refund_next
