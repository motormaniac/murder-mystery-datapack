# Called by the server every tick between a win and the next round.
scoreboard players remove .reset_in freeze.global 1
execute if score .reset_in freeze.global matches 0 run return run function freeze:round/new
function freeze:round/show_countdown
