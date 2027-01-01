# Called after player 1 clicked Start.
execute store success score .ok btest if score .playing buckshot.game matches 1 if score .round buckshot.game matches 1 if entity @e[tag=buckshot.active]
function btest:pass_if {name:"clicking Start starts round 1"}
execute store success score .ok btest unless entity @e[tag=buckshot.alive,scores={buckshot.charges=2..}] if entity @e[tag=buckshot.alive,scores={buckshot.seat=1,buckshot.charges=1}] if entity @e[tag=buckshot.alive,scores={buckshot.seat=3,buckshot.charges=1}]
function btest:pass_if {name:"round 1 starts with 1 charge"}
