# Called where each player will stand, for each seat of a new table. Takes its number and the direction it faces.
$summon minecraft:marker ~ ~ ~ {Tags:["buckshot.part","buckshot.seat_spot","buckshot.new"],Rotation:[$(yaw)f,0f]}
$execute rotated $(yaw) 0 run summon minecraft:text_display ^ ^1.15 ^1.7 {Tags:["buckshot.part","buckshot.plate","buckshot.new"],billboard:"center",transformation:{translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$scoreboard players set @e[tag=buckshot.new] buckshot.seat $(seat)
tag @e[tag=buckshot.new] remove buckshot.new
