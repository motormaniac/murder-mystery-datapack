# Called as and at the current player's seat, to show what they can do.
function buckshot:panel/clear
tag @s add buckshot.viewer
# Choosing who to shoot, or using an item.
tag @e[type=minecraft:marker,tag=buckshot.alive,tag=!buckshot.active] add buckshot.choice
function buckshot:turn/draw_targets {verb:"Shoot ",action:1,color:"red"}
function buckshot:panel/add {x:0,y:1.55,width:1.0,action:1,target:0,text:'{text:"Shoot yourself",color:"yellow"}'}
execute as @e[type=minecraft:item_display,tag=buckshot.item] if score @s buckshot.seat = @e[tag=buckshot.viewer,limit=1] buckshot.seat at @s run function buckshot:turn/draw_item_box
tag @s remove buckshot.viewer
