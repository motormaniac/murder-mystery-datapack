# Called as a player being asked a question, where they stand in their booth. Takes how far away the buttons go, in blocks.
# Buttons use negative slots, because choices count up from 1.
$summon minecraft:interaction ~1.3 ~ ~$(z) {Tags:["myst.booth_part","myst.new","myst.aimable","myst.booth_confirm"],width:1.8f,height:0.6f,data:{name:"Confirm"}}
$summon minecraft:text_display ~1.3 ~0.1 ~$(z) {Tags:["myst.booth_part","myst.new","myst.booth_label","myst.confirm_label"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$summon minecraft:interaction ~-1.3 ~ ~$(z) {Tags:["myst.booth_part","myst.new","myst.aimable","myst.booth_skip"],width:1.8f,height:0.6f,data:{name:"Skip"}}
$summon minecraft:text_display ~-1.3 ~0.1 ~$(z) {Tags:["myst.booth_part","myst.new","myst.booth_label","myst.skip_label"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[tag=myst.new,tag=myst.booth_confirm] myst.booth_slot -1
scoreboard players set @e[tag=myst.new,tag=myst.confirm_label] myst.booth_slot -1
scoreboard players set @e[tag=myst.new,tag=myst.booth_skip] myst.booth_slot -2
scoreboard players set @e[tag=myst.new,tag=myst.skip_label] myst.booth_slot -2
