# Called where the player stands in their booth. Takes where a button goes, its tag and its name.
# The marker holds the button's name and state, and the text shows it.
$summon minecraft:marker ~$(x) ~$(y) ~$(z) {Tags:["myst.booth_part","myst.new","myst.new_button","myst.target","$(tag)"],data:{name:"$(name)"}}
$summon minecraft:text_display ~$(x) ~$(y) ~$(z) {Tags:["myst.booth_part","myst.new","myst.new_button","myst.booth_label"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[tag=myst.new_button] myst.booth_slot = .slot myst
tag @e[tag=myst.new_button] remove myst.new_button
