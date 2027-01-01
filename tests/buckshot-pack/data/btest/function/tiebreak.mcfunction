# Called to check how the game is won.
function btest:restart
scoreboard players set .round buckshot.game 3
scoreboard players set @e[tag=buckshot.seat_spot] buckshot.wins 1
function buckshot:round/next
execute store success score .ok btest if score .round buckshot.game matches 4 if score .max_charges buckshot.game matches 4 if score .playing buckshot.game matches 1
function btest:pass_if {name:"a tie after round 3 plays another round with the same rules"}
scoreboard players set @e[tag=buckshot.seat_spot,scores={buckshot.seat=2}] buckshot.wins 2
function buckshot:round/next
execute store success score .ok btest if data storage buckshot:game {next:"game/finish"}
function btest:pass_if {name:"the player with the most rounds wins the game"}
function btest:flush
