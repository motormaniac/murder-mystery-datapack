# Called as and at each empty seat while no game is running.
summon minecraft:interaction ~ ~ ~ {Tags:["buckshot.part","buckshot.panel","buckshot.box","buckshot.sit_box","buckshot.new"],width:0.9f,height:1.8f,response:true}
summon minecraft:text_display ~ ~1 ~ {Tags:["buckshot.part","buckshot.panel"],billboard:"center",text:{text:"Click to sit",color:"green"}}
scoreboard players operation @e[tag=buckshot.new] buckshot.seat = @s buckshot.seat
tag @e[tag=buckshot.new] remove buckshot.new
