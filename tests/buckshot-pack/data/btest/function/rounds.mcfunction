# Called to check the first load and its buttons.
function btest:flush
execute store result score .n btest if data storage buckshot:game shells[]
scoreboard players operation .sum btest = .live buckshot.game
scoreboard players operation .sum btest += .blank buckshot.game
execute store success score .ok btest if score .n btest = .sum btest if score .n btest matches 2..8 if score .live buckshot.game matches 1.. if score .blank buckshot.game matches 1..
function btest:pass_if {name:"a load has 2 to 8 shells, with both kinds"}
execute store success score .ok btest unless entity @e[tag=buckshot.item] unless entity @e[tag=buckshot.shell]
function btest:pass_if {name:"round 1 has no items, and the shells are hidden once loaded"}
execute store result score .n btest if entity @e[tag=buckshot.box]
execute store success score .ok btest if score .n btest matches 2
function btest:pass_if {name:"the current player can shoot their opponent or themselves"}
execute as @e[type=text_display,tag=buckshot.panel] run function btest:print with entity @s
scoreboard players set .n btest 0
execute as @e[type=text_display,tag=buckshot.panel] if data entity @s text.extra[{text:"One"}] run scoreboard players add .n btest 1
execute as @e[type=text_display,tag=buckshot.panel] if data entity @s text.extra[{text:"Two"}] run scoreboard players add .n btest 1
execute store success score .ok btest if score .n btest matches 1
function btest:pass_if {name:"the Shoot button names the opponent"}
