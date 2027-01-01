# Called as a player who clicked an empty seat. Takes the seat's number.
execute if entity @s[tag=buckshot.player] run return 0
execute if score .playing buckshot.game matches 1 run return 0
$tag @e[type=minecraft:marker,tag=buckshot.seat_spot,scores={buckshot.seat=$(seat)}] add buckshot.mine
execute if entity @e[tag=buckshot.mine,tag=buckshot.taken] run return run tag @e[tag=buckshot.mine] remove buckshot.mine
tag @s add buckshot.player
scoreboard players add .last_sitter buckshot.game 1
scoreboard players operation @s buckshot.sitter = .last_sitter buckshot.game
scoreboard players operation @s buckshot.seat = @e[tag=buckshot.mine,limit=1] buckshot.seat
scoreboard players set @s buckshot.sneak 0

# Turn the player's name into text that can be copied.
tag @s add buckshot.naming
summon minecraft:text_display ~ ~ ~ {Tags:["buckshot.part","buckshot.name"],text:{selector:"@e[tag=buckshot.naming]"}}
tag @s remove buckshot.naming
data modify entity @e[tag=buckshot.mine,limit=1] data.name set from entity @e[tag=buckshot.name,limit=1] text
data modify entity @e[tag=buckshot.mine,limit=1] data.player set from entity @s UUID
kill @e[tag=buckshot.name]

execute as @e[tag=buckshot.mine] run function buckshot:seat/take
execute at @e[tag=buckshot.mine] run tp @s ~ ~ ~ ~ 20
tag @e[tag=buckshot.mine] remove buckshot.mine
title @s actionbar {text:"Hold sneak to leave the table",color:"gray"}
function buckshot:lobby/draw
