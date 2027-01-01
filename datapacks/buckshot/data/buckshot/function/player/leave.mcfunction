# Called as a player who chose to leave the table.
tag @s add buckshot.self
execute as @e[type=minecraft:marker,tag=buckshot.taken] if score @s buckshot.sitter = @e[tag=buckshot.self,limit=1] buckshot.sitter run tag @s add buckshot.leaving
tag @s remove buckshot.self
function buckshot:player/forget
title @s actionbar {text:"You left the table",color:"gray"}
execute as @e[tag=buckshot.leaving] run function buckshot:seat/vacate
