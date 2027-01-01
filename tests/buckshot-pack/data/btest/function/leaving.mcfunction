# Called to check leaving in the middle of a game.
function btest:restart
function btest:turn {seat:1}
data modify storage buckshot:game shells set value [{live:0b},{live:0b},{live:1b}]
function buckshot:turn/continue
execute as @e[tag=btest.p3] run function buckshot:player/leave
function btest:flush
execute store result score .n btest if entity @e[tag=buckshot.box,scores={buckshot.action=1}]
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=1}] if score .n btest matches 3
function btest:pass_if {name:"when someone else leaves, the turn continues without them"}
execute as @e[tag=btest.p1] run function buckshot:player/leave
function btest:flush
execute store success score .ok btest if entity @e[tag=buckshot.active,scores={buckshot.seat=3}] unless entity @e[tag=btest.p1,tag=buckshot.player]
function btest:pass_if {name:"when the current player leaves, the next one goes"}
scoreboard players operation @e[tag=buckshot.seat_spot,scores={buckshot.seat=4}] buckshot.gone = .gone_time buckshot.global
execute as @e[tag=buckshot.seat_spot,scores={buckshot.seat=4}] run function buckshot:player/check_gone
execute store success score .ok btest if data storage buckshot:game {next:"game/finish"}
function btest:pass_if {name:"being offline too long loses the seat, and the last player wins the game"}
function btest:flush
execute as @e[tag=btest.p4] run function buckshot:player/tick
execute store success score .ok btest if score .playing buckshot.game matches 0 unless entity @e[tag=btest.p4,tag=buckshot.player] if entity @e[tag=btest.p2,tag=buckshot.player]
function btest:pass_if {name:"a returning player finds their seat gone, and the rest stay seated"}
