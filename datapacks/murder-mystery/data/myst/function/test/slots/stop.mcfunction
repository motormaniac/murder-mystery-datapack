# Called by an admin to end the slot test, and before each new one.
clear @a *[custom_data~{myst:{knife:1b}}]
tag @a remove myst.slot_test
tag @a remove myst.slot_spent
tag @a remove myst.armed
