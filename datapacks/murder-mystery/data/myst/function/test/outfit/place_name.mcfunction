# Called as and at each character wearing a test outfit, every tick. Takes how high to put their name, in blocks.
$execute as @e[type=minecraft:text_display,tag=myst.name_tag] if score @s myst.id = .id myst run tp @s ~ ~$(height) ~
