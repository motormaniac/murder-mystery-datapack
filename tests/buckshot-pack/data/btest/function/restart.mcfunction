# Called to end any game and start one with 4 players. Stops at the first turn.
function buckshot:game/finish
execute as @e[tag=btest.p1] run function buckshot:lobby/sit {seat:1}
execute as @e[tag=btest.p2] run function buckshot:lobby/sit {seat:3}
execute as @e[tag=btest.p3] run function buckshot:lobby/sit {seat:2}
execute as @e[tag=btest.p4] run function buckshot:lobby/sit {seat:4}
function buckshot:game/start
function btest:flush
