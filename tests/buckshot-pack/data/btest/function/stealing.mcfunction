# Called to check Adrenaline.
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:1b},{live:0b}]
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] run function buckshot:item/give {type:8}
scoreboard players set .target buckshot 0
function btest:use_adrenaline
execute store success score .ok btest if score .usable buckshot matches 0
function btest:pass_if {name:"Adrenaline can't steal Adrenaline"}
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] run function buckshot:item/give {type:4}
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] run function buckshot:item/give {type:5}
scoreboard players set .sawn buckshot.game 1
scoreboard players set @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] buckshot.skip 1
function btest:use_adrenaline
execute store success score .ok btest if score .usable buckshot matches 0 if score .stealing buckshot.game matches 0
function btest:pass_if {name:"Adrenaline is refused if nothing it could steal is usable"}
scoreboard players set .sawn buckshot.game 0
scoreboard players set @e[tag=buckshot.seat_spot] buckshot.skip 0
kill @e[tag=buckshot.item,scores={buckshot.type=4..5}]
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] run function buckshot:item/give {type:7}
function btest:use_adrenaline
execute store result score .n btest if entity @e[tag=buckshot.box,scores={buckshot.action=5}]
execute store success score .ok btest if score .n btest matches 1 if score .stealing buckshot.game matches 1..
function btest:pass_if {name:"Adrenaline shows what can be stolen"}
scoreboard players operation .target buckshot = @e[tag=buckshot.box,scores={buckshot.action=5},limit=1] buckshot.target
scoreboard players set .action buckshot 5
function buckshot:click/run
execute store result score .first btest run data get storage buckshot:game shells[0].live
execute store success score .ok btest if score .first btest matches 0 unless entity @e[tag=buckshot.item,scores={buckshot.type=7}] if score .stealing buckshot.game matches 0
function btest:pass_if {name:"a stolen item is used right away"}
function btest:step
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=3}] run function buckshot:item/give {type:7}
execute as @e[tag=buckshot.active] run function buckshot:item/give {type:8}
function btest:use_adrenaline
scoreboard players set .stealing buckshot.game 1
function buckshot:game/tick
execute store success score .ok btest unless entity @e[tag=buckshot.box,scores={buckshot.action=5}] if entity @e[tag=buckshot.box,scores={buckshot.action=1}] if entity @e[tag=buckshot.item,scores={buckshot.type=7}]
function btest:pass_if {name:"Adrenaline wears off"}
