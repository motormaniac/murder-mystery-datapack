# Called where a button or item can be clicked, for the seat tagged buckshot.viewer. Takes its size and what clicking it does.
$summon minecraft:interaction ~ ~-0.05 ~ {Tags:["buckshot.part","buckshot.panel","buckshot.box","buckshot.new_box"],width:$(width)f,height:$(height)f,response:true}
scoreboard players operation @e[tag=buckshot.new_box] buckshot.seat = @e[tag=buckshot.viewer,limit=1] buckshot.seat
$scoreboard players set @e[tag=buckshot.new_box] buckshot.action $(action)
$scoreboard players set @e[tag=buckshot.new_box] buckshot.target $(target)
scoreboard players operation @e[tag=buckshot.new_box] buckshot.type = .box_type buckshot
tag @e[tag=buckshot.new_box] remove buckshot.new_box
