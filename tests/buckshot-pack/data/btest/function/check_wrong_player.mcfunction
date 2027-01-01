# Called after player 2 clicked player 1's button.
execute store success score .ok btest if score .playing buckshot.game matches 0
function btest:pass_if {name:"players can't click each other's buttons"}
