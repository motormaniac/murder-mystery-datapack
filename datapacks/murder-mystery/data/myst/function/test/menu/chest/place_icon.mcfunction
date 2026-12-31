# Called at a menu chest being drawn. Takes a character's ID, name, color and slot.
$item replace block ~ ~ ~ container.$(slot) with minecraft:leather_chestplate[dyed_color=$(color),item_name=$(name),max_stack_size=1,attribute_modifiers=[],tooltip_display={hidden_components:["minecraft:dyed_color"]},custom_data={myst:{menu:1b,pick:$(id)}}]
