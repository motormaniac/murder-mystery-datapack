# Called after the head test starts. Every character should wear one of the 4 heads, with a skin, and keep their armor.
execute store result score .all mtest if entity @e[tag=myst.character]
scoreboard players set .n mtest 0
execute as @e[tag=myst.character] if items entity @s armor.head player_head if items entity @s armor.chest leather_chestplate if data entity @s equipment.head.components."minecraft:profile".properties[{name:"textures"}].value run scoreboard players add .n mtest 1
execute store success score .ok mtest if score .all mtest matches 4.. if score .n mtest = .all mtest
function mtest:pass_if {name:"every character wears a head with a skin, and armor"}
# Characters 4 colors apart share a head, and the rest don't.
data modify storage mtest:outfit seen set value []
execute as @e[tag=myst.character] if score @s myst.color matches 0..3 run data modify storage mtest:outfit seen append from entity @s equipment.head.components."minecraft:profile".properties[0].value
scoreboard players set .different mtest 1
data modify storage mtest:outfit first set from storage mtest:outfit seen[0]
execute store success score .changed mtest run data modify storage mtest:outfit first set from storage mtest:outfit seen[1]
execute if score .changed mtest matches 0 run scoreboard players set .different mtest 0
execute store success score .changed mtest run data modify storage mtest:outfit first set from storage mtest:outfit seen[2]
execute if score .changed mtest matches 0 run scoreboard players set .different mtest 0
execute store success score .changed mtest run data modify storage mtest:outfit first set from storage mtest:outfit seen[3]
execute if score .changed mtest matches 0 run scoreboard players set .different mtest 0
execute store success score .ok mtest if score .different mtest matches 1
function mtest:pass_if {name:"neighboring colors get different heads"}
