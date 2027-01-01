# Called where the center of a new table goes, on the floor.
summon minecraft:marker ~ ~ ~ {Tags:["buckshot.part","buckshot.table"]}
scoreboard players operation @e[tag=buckshot.table] buckshot.build = .build buckshot.game
summon minecraft:block_display ~ ~ ~ {Tags:["buckshot.part"],block_state:{id:"minecraft:dark_oak_planks"},transformation:{translation:[-1.75f,0.7f,-1.75f],scale:[3.5f,0.1f,3.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["buckshot.part"],block_state:{id:"minecraft:green_wool"},transformation:{translation:[-1.65f,0.795f,-1.65f],scale:[3.3f,0.01f,3.3f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display ~ ~ ~ {Tags:["buckshot.part"],block_state:{id:"minecraft:dark_oak_log"},transformation:{translation:[-0.3f,0f,-0.3f],scale:[0.6f,0.7f,0.6f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

# The shotgun points along the direction its parts face.
summon minecraft:block_display ~ ~0.86 ~ {Tags:["buckshot.part","buckshot.gun","buckshot.barrel"],teleport_duration:5,Rotation:[90f,0f],block_state:{id:"minecraft:gray_concrete"},transformation:{translation:[-0.04f,-0.04f,0f],scale:[0.08f,0.08f,0.7f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display ~ ~0.86 ~ {Tags:["buckshot.part","buckshot.gun"],teleport_duration:5,Rotation:[90f,0f],block_state:{id:"minecraft:spruce_planks"},transformation:{translation:[-0.05f,-0.07f,0.15f],scale:[0.1f,0.05f,0.25f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display ~ ~0.86 ~ {Tags:["buckshot.part","buckshot.gun"],teleport_duration:5,Rotation:[90f,0f],block_state:{id:"minecraft:spruce_planks"},transformation:{translation:[-0.05f,-0.1f,-0.45f],scale:[0.1f,0.12f,0.45f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

execute positioned ~ ~ ~2.5 run function buckshot:build_seat {seat:1,yaw:180}
execute positioned ~-2.5 ~ ~ run function buckshot:build_seat {seat:2,yaw:-90}
execute positioned ~ ~ ~-2.5 run function buckshot:build_seat {seat:3,yaw:0}
execute positioned ~2.5 ~ ~ run function buckshot:build_seat {seat:4,yaw:90}
function buckshot:lobby/draw
