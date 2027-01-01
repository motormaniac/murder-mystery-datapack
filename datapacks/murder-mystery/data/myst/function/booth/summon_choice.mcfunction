# Called as each character that can be chosen, where its copy goes. Takes how high its name floats, in blocks.
# The copy isn't tagged myst.character, so the rest of the game ignores it.
summon minecraft:mannequin ~ ~ ~ {Tags:["myst.booth_part","myst.new","myst.target","myst.choice","myst.new_choice"],Rotation:[180f,0f],immovable:true,Invulnerable:true,NoGravity:true,Silent:true,hide_description:true}
scoreboard players operation @e[tag=myst.new_choice] myst.id = @s myst.id
scoreboard players operation @e[tag=myst.new_choice] myst.booth_slot = .index myst

# Look like the character.
execute if entity @s[type=minecraft:player] run data modify entity @e[tag=myst.new_choice,limit=1] profile.id set from entity @s UUID
execute if entity @s[type=minecraft:mannequin] run data modify entity @e[tag=myst.new_choice,limit=1] profile set from entity @s profile
item replace entity @e[tag=myst.new_choice] armor.head from entity @s armor.head
item replace entity @e[tag=myst.new_choice] armor.chest from entity @s armor.chest
item replace entity @e[tag=myst.new_choice] armor.legs from entity @s armor.legs
item replace entity @e[tag=myst.new_choice] armor.feet from entity @s armor.feet
execute if data entity @s active_effects[{id:"minecraft:invisibility"}] run effect give @e[tag=myst.new_choice] minecraft:invisibility infinite 0 true

# The game hides an invisible character's own name, so use floating text. It turns the selector into a name that can be copied.
tag @s add myst.naming
$summon minecraft:text_display ~ ~$(label) ~ {Tags:["myst.booth_part","myst.new","myst.booth_label","myst.new_label"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[0.75f,0.75f,0.75f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:{selector:"@e[tag=myst.naming]"}}
tag @s remove myst.naming
scoreboard players operation @e[tag=myst.new_label] myst.booth_slot = .index myst
data modify entity @e[tag=myst.new_choice,limit=1] data.name set from entity @e[tag=myst.new_label,limit=1] text
tag @e[tag=myst.new_label] remove myst.new_label
tag @e[tag=myst.new_choice] remove myst.new_choice
