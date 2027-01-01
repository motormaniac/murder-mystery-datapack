# Called to check what each item does, with 2 players in round 2.
scoreboard players set .n btest 0
function btest:turn {seat:1}
scoreboard players set @e[tag=buckshot.alive] buckshot.charges 2
data modify storage buckshot:game shells set value [{live:1b},{live:0b},{live:0b}]
function btest:use {type:1}
execute store success score .ok btest if data storage buckshot:text {secret:{text:"The current shell is live"}} unless entity @e[tag=buckshot.item]
function btest:pass_if {name:"Magnifying Glass shows the current shell and is used up"}
function btest:step
function btest:use {type:2}
execute store result score .n btest if data storage buckshot:game shells[]
execute store success score .ok btest if score .n btest matches 2 if data storage buckshot:game {shells:[{live:0b}]} unless data storage buckshot:game shells[{live:1b}]
function btest:pass_if {name:"Beer ejects the current shell"}
function btest:step
function btest:use {type:3}
function btest:step
function btest:use {type:3}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.charges=3}]
function btest:pass_if {name:"Cigarettes give 1 charge, up to the maximum"}
function btest:step
scoreboard players set .rules buckshot.game 3
scoreboard players set @e[tag=buckshot.active] buckshot.charges 0
function btest:use {type:3}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.charges=0}]
function btest:pass_if {name:"Cigarettes do nothing once the defibrillator is cut"}
scoreboard players set .rules buckshot.game 2
function btest:step
data modify storage buckshot:game shells set value [{live:1b},{live:1b},{live:0b}]
function btest:use {type:4}
function btest:step
function btest:use {type:4}
execute store success score .ok btest if entity @e[tag=buckshot.item,scores={buckshot.type=4}] if score .usable buckshot matches 0
function btest:pass_if {name:"a second Hand Saw is refused and kept"}
scoreboard players set @e[tag=buckshot.alive] buckshot.charges 3
function btest:shoot {seat:3}
execute store success score .ok btest if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=1}] if score .sawn buckshot.game matches 0
function btest:pass_if {name:"Hand Saw doubles the damage of one shot"}
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:0b},{live:1b},{live:1b}]
function btest:use {type:5}
execute store success score .ok btest if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.skip=1}]
function btest:pass_if {name:"Handcuffs pick the only opponent"}
function btest:step
function btest:use {type:5}
execute store success score .ok btest if score .usable buckshot matches 0
function btest:pass_if {name:"Handcuffs can't be used twice on the same player"}
function btest:shoot {seat:3}
function btest:step
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=1}] if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.skip=0}]
function btest:pass_if {name:"a handcuffed player skips one turn"}
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:0b},{live:1b}]
function btest:use {type:6}
execute store success score .ok btest if data storage buckshot:text {secret:{text:"Counting the current shell as 1, shell 2 is live"}}
function btest:pass_if {name:"Burner Phone tells about a later shell"}
function btest:step
data modify storage buckshot:game shells set value [{live:1b}]
function btest:use {type:6}
execute store success score .ok btest if data storage buckshot:text {secret:{text:"How unfortunate... there are no later shells"}}
function btest:pass_if {name:"Burner Phone knows nothing with one shell left"}
function btest:step
function btest:use {type:7}
execute store result score .first btest run data get storage buckshot:game shells[0].live
execute store success score .ok btest if score .first btest matches 0
function btest:pass_if {name:"Inverter swaps the current shell"}
function btest:step
scoreboard players set .medicine_chance buckshot.global 100
scoreboard players set @e[tag=buckshot.active] buckshot.charges 1
function btest:use {type:9}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.charges=3}]
function btest:pass_if {name:"Expired Medicine can give 2 charges"}
function btest:step
scoreboard players set .medicine_chance buckshot.global 0
function btest:use {type:9}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.charges=2}]
function btest:pass_if {name:"Expired Medicine can cost 1 charge"}
function btest:step
scoreboard players set @e[tag=buckshot.active] buckshot.charges 0
function btest:use {type:9}
function btest:step
execute store success score .ok btest if entity @e[tag=buckshot.seat_spot,scores={buckshot.seat=3,buckshot.wins=1}]
function btest:pass_if {name:"Expired Medicine can kill, which ends the round"}
scoreboard players set .medicine_chance buckshot.global 50
function btest:flush
execute store result score .n btest if entity @e[type=item_display,tag=buckshot.item]
execute store success score .ok btest if score .round buckshot.game matches 3 if score .n btest matches 8 if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=4}]
function btest:pass_if {name:"round 3 gives 4 charges and 4 items each"}
execute store result score .n btest if entity @e[tag=buckshot.box]
execute store success score .ok btest if score .n btest matches 6
function btest:pass_if {name:"the current player can click only their own items"}
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=1}] run function btest:give_ten
execute store result score .n btest if entity @e[type=item_display,tag=buckshot.item,scores={buckshot.seat=1}]
execute store success score .ok btest if score .n btest matches 8
function btest:pass_if {name:"players hold at most 8 items"}
function btest:turn_keep_items
scoreboard players set .reached btest 0
execute as @e[type=item_display,tag=buckshot.item,scores={buckshot.seat=1}] run function btest:aim_at
execute store success score .ok btest if score .reached btest matches 8
function btest:pass_if {name:"every item can be aimed at from the seat, without another in the way"}
