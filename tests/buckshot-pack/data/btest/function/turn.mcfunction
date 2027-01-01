# Called to give a seat the turn, with no items on the table. Takes the seat.
function buckshot:panel/clear
kill @e[tag=buckshot.item]
tag @e[tag=buckshot.active] remove buckshot.active
$tag @e[tag=buckshot.seat_spot,scores={buckshot.seat=$(seat)}] add buckshot.active
scoreboard players set @e[tag=buckshot.seat_spot] buckshot.skip 0
scoreboard players set .wait buckshot.game 0
scoreboard players set .sawn buckshot.game 0
scoreboard players set .direction buckshot.game 1
