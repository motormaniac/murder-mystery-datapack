# Called to make player 2 click player 1's Start button.
data modify storage btest:t uuid set from entity @e[tag=btest.p2,limit=1] UUID
function btest:click
