# Called as each character wearing a test outfit when the outfit test stops.
effect clear @s minecraft:invisibility
item replace entity @s armor.head with minecraft:air
item replace entity @s armor.chest with minecraft:air
item replace entity @s armor.legs with minecraft:air
item replace entity @s armor.feet with minecraft:air
tag @s remove myst.dressed
