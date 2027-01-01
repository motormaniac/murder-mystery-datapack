# Called when an item tells the current player something nobody else should know. The text is in storage.
execute as @a[tag=buckshot.player] if score @s buckshot.seat = @e[tag=buckshot.active,limit=1] buckshot.seat at @s run function buckshot:item/show_secret
