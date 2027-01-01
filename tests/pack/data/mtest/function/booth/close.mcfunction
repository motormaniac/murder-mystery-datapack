# Called to close every booth. Player 2 acts like they were offline, by keeping their booth tags.
tag @e[tag=mtest.p2] remove myst.in_booth
function myst:booth/close_all
tag @e[tag=mtest.p2] add myst.in_booth
