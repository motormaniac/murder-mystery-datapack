# Called to seat players 1 and 2 across from each other.
execute as @e[tag=btest.p1] run function buckshot:lobby/sit {seat:1}
execute as @e[tag=btest.p2] run function buckshot:lobby/sit {seat:1}
execute store success score .ok btest unless entity @e[tag=btest.p2,tag=buckshot.player]
function btest:pass_if {name:"a taken seat can't be taken again"}
execute as @e[tag=btest.p2] run function buckshot:lobby/sit {seat:3}
execute store success score .ok btest positioned 0.5 100 3.0 if entity @e[tag=btest.p1,distance=..0.1,y_rotation=180]
function btest:pass_if {name:"sitting moves the player to their seat, facing the table"}
execute as @e[tag=buckshot.plate,scores={buckshot.seat=1}] run function btest:print with entity @s
execute store success score .ok btest as @e[tag=buckshot.plate,scores={buckshot.seat=1}] if data entity @s text.extra[0]
function btest:pass_if {name:"the seat shows a name"}
