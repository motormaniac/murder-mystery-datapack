# Called at the current player's seat. Takes the look, name, code and place of an item they can steal.
$summon minecraft:item_display ^$(x) ^$(y) ^1.7 {Tags:["buckshot.part","buckshot.panel"],billboard:"center",item:{id:"minecraft:$(id)",count:1},item_display:"gui",transformation:{translation:[0f,0.1f,0f],scale:[0.24f,0.24f,0.24f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$summon minecraft:text_display ^$(x) ^$(y) ^1.7 {Tags:["buckshot.part","buckshot.panel"],billboard:"center",line_width:60,transformation:{translation:[0f,0.24f,0f],scale:[0.17f,0.17f,0.17f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:"$(name)"}
$execute positioned ^$(x) ^$(y) ^1.7 run function buckshot:panel/add_box {width:0.34,height:0.38,action:5,target:$(code)}
