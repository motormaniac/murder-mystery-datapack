# Called as each character that can be chosen, at the bottom center of the block where its head goes.
# The marker stands for the character. It isn't tagged myst.character, so the rest of the game ignores it.
summon minecraft:marker ~ ~ ~ {Tags:["myst.booth_part","myst.new","myst.target","myst.choice","myst.new_choice"]}
scoreboard players operation @e[tag=myst.new_choice] myst.id = @s myst.id
scoreboard players operation @e[tag=myst.new_choice] myst.booth_slot = .index myst

# Use a head block, because phones show every head on an armor stand with the same default skin.
# Use the head the character is wearing. Otherwise, use their own skin.
setblock ~ ~ ~ minecraft:player_head[rotation=0]
summon minecraft:item_display ~ ~ ~ {Tags:["myst.head_reader"],view_range:0f}
execute if entity @s[type=minecraft:mannequin] run data modify block ~ ~ ~ profile set from entity @s profile
execute if entity @s[type=minecraft:player] run loot replace entity @e[tag=myst.head_reader] contents loot myst:own_head
execute if items entity @s armor.head minecraft:player_head run item replace entity @e[tag=myst.head_reader] contents from entity @s armor.head
data modify block ~ ~ ~ profile set from entity @e[tag=myst.head_reader,limit=1] item.components."minecraft:profile"
kill @e[tag=myst.head_reader]

# Text turns the selector into a name that can be copied.
tag @s add myst.naming
summon minecraft:text_display ~ ~0.55 ~ {Tags:["myst.booth_part","myst.new","myst.booth_label","myst.new_label"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[0.45f,0.45f,0.45f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:{selector:"@e[tag=myst.naming]"}}
tag @s remove myst.naming
scoreboard players operation @e[tag=myst.new_label] myst.booth_slot = .index myst
data modify entity @e[tag=myst.new_choice,limit=1] data.name set from entity @e[tag=myst.new_label,limit=1] text
tag @e[tag=myst.new_label] remove myst.new_label
tag @e[tag=myst.new_choice] remove myst.new_choice
