# Called to have the current player shoot a seat, or 0 for themselves. Only skips the aiming and the pause after.
$scoreboard players set .target buckshot $(seat)
scoreboard players set .action buckshot 1
function buckshot:click/run
function btest:step
function btest:step
