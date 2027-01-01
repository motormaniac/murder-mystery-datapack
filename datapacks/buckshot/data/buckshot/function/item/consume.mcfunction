# Called when an item is used or stolen. .target buckshot is its code.
execute as @e[tag=buckshot.item] if score @s buckshot.code = .target buckshot run kill @s
