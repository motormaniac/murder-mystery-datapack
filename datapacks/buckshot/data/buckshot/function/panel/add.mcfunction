# Called at the seat tagged buckshot.viewer, which the button is for. Takes where it goes, how wide it is, what it does and its text.
# x is how far left of the seat's center it is, in blocks.
$summon minecraft:text_display ^$(x) ^$(y) ^1.7 {Tags:["buckshot.part","buckshot.panel"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},text:$(text)}
$execute positioned ^$(x) ^$(y) ^1.7 run function buckshot:panel/add_box {width:$(width),height:0.3,action:$(action),target:$(target)}
