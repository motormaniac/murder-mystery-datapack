# Called to check turn order and choosing a target with 4 players.
function btest:restart
execute store result score .n btest if entity @e[tag=buckshot.box,scores={buckshot.action=1}]
execute store success score .ok btest if score .n btest matches 4
function btest:pass_if {name:"with 4 players, there are 3 opponents to shoot and yourself"}
function btest:turn {seat:4}
data modify storage buckshot:game shells set value [{live:0b},{live:0b},{live:0b},{live:0b},{live:0b},{live:0b},{live:1b}]
function btest:shoot {seat:2}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=1}]
function btest:pass_if {name:"turns go around the table"}
function btest:use {type:11}
function btest:step
function btest:shoot {seat:2}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=4}]
function btest:pass_if {name:"Remote reverses the turn order"}
function btest:use {type:10}
execute store result score .n btest if entity @e[tag=buckshot.box,scores={buckshot.action=2}]
execute store success score .ok btest if score .n btest matches 3 if score .wait buckshot.game matches 0
function btest:pass_if {name:"Jammer asks who to skip"}
scoreboard players set .action buckshot 2
scoreboard players set .target buckshot 3
function buckshot:click/run
function btest:step
function btest:shoot {seat:2}
function btest:step
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=2}]
function btest:pass_if {name:"a jammed player is skipped"}
scoreboard players set @e[tag=buckshot.seat_spot,scores={buckshot.seat=1}] buckshot.charges 0
data modify storage buckshot:game shells set value [{live:1b},{live:0b},{live:0b}]
function btest:shoot {seat:1}
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=4}] if score .round_over buckshot.game matches 0
function btest:pass_if {name:"dead players are passed over, and the round goes on"}
