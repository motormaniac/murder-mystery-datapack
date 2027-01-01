# Called to check what each kind of shot does.
function btest:turn {seat:1}
scoreboard players set @e[tag=buckshot.alive] buckshot.charges 3
data modify storage buckshot:game shells set value [{live:0b},{live:0b},{live:1b},{live:1b},{live:0b}]
function btest:shoot {seat:0}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=1,buckshot.charges=3}]
function btest:pass_if {name:"a blank at yourself gives another turn"}
function btest:shoot {seat:3}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=3,buckshot.charges=3}]
function btest:pass_if {name:"a blank at someone else ends the turn"}
function btest:shoot {seat:0}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=1}] if entity @e[tag=buckshot.seat_spot,scores={buckshot.seat=3,buckshot.charges=2}]
function btest:pass_if {name:"a live shell at yourself costs a charge and ends the turn"}
scoreboard players set @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] buckshot.charges 1
data modify storage buckshot:game shells set value [{live:1b},{live:1b},{live:0b}]
function btest:shoot {seat:3}
execute store success score .ok btest if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=0}]
function btest:pass_if {name:"losing the last charge doesn't kill"}
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:0b}]
function btest:shoot {seat:3}
execute store result score .n btest if data storage buckshot:game shells[]
execute store success score .ok btest if score .n btest matches 2.. if entity @e[tag=buckshot.shell] if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=0}]
function btest:pass_if {name:"an empty shotgun is loaded again, and charges carry over"}
function btest:step
function btest:step
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=3}]
function btest:pass_if {name:"the next player goes first after a reload"}
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:1b},{live:0b}]
function btest:shoot {seat:3}
execute store success score .ok btest if entity @e[tag=buckshot.seat_spot,scores={buckshot.seat=1,buckshot.wins=1}] unless entity @e[tag=buckshot.alive,scores={buckshot.seat=3}]
function btest:pass_if {name:"a hit with no charges kills, and the last one standing wins the round"}
function btest:flush
execute store result score .n btest if entity @e[type=item_display,tag=buckshot.item]
execute store success score .ok btest if score .round buckshot.game matches 2 if score .n btest matches 4 if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=3}]
function btest:pass_if {name:"round 2 revives everyone with 3 charges and deals 2 items each"}
