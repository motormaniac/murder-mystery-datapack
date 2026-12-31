# Called as a player who just moved to another hotbar slot. The new slot is in .slot myst.
scoreboard players operation @s myst.slot = .slot myst
scoreboard players operation @s myst.slot_since = .now myst
tag @s remove myst.armed
tag @s remove myst.slot_spent

# Give the knife only once they've left slot 1, so nobody starts out holding it.
# Iron swords are left out of the swords tag, so they don't also hit characters next to the target.
# Without attribute modifiers, it hits as hard and as fast as a fist.
execute unless score @s myst.slot matches 0 unless items entity @s hotbar.0 *[custom_data~{myst:{knife:1b}}] run item replace entity @s hotbar.0 with minecraft:iron_sword[attribute_modifiers=[],item_name="Knife",max_stack_size=1,custom_data={myst:{knife:1b}}]
