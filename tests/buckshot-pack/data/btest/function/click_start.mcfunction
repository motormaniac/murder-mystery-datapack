# Called to make player 1 click their own Start button.
data modify storage btest:t uuid set from entity @e[tag=btest.p1,limit=1] UUID
function btest:click
