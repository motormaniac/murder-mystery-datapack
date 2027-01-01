# Called by an admin who wants to test items that show in the hotbar but not in the hand, on every player.
# Replaces whatever is in slots 1 to 5. The hidden items are all paper, so only their models and names differ.
function myst:test/hidden_items/stop
item replace entity @a hotbar.0 with minecraft:paper[item_model="myst:test/poison",item_name="Poison Tap",max_stack_size=1,custom_data={myst:{hidden_test:1b}}]
item replace entity @a hotbar.1 with minecraft:paper[item_model="myst:test/mimic",item_name="Mimic",max_stack_size=1,custom_data={myst:{hidden_test:1b}}]
item replace entity @a hotbar.2 with minecraft:paper[item_model="myst:test/aura",item_name="Death Aura",max_stack_size=1,custom_data={myst:{hidden_test:1b}}]
# Two things to compare with: ordinary visible paper, and a real empty hand.
item replace entity @a hotbar.3 with minecraft:paper[item_name="Visible paper",max_stack_size=1,custom_data={myst:{hidden_test:1b}}]
item replace entity @a hotbar.4 with minecraft:air
