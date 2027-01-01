# Called after the winner is announced. Everyone stays seated for another game.
scoreboard players set .playing buckshot.game 0
scoreboard players set .wait buckshot.game 0
kill @e[tag=buckshot.item]
kill @e[tag=buckshot.shell]
tag @e[tag=buckshot.seat_spot] remove buckshot.alive
tag @e[tag=buckshot.seat_spot] remove buckshot.active
function buckshot:shot/rest
function buckshot:lobby/draw
