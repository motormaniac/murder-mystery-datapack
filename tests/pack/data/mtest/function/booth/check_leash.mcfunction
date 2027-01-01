# Called after moving player 1 out of place.
scoreboard players operation .p1 mtest = @e[tag=mtest.p1,limit=1] myst.booth
execute as @e[type=marker,tag=myst.booth_spot] if score @s myst.booth = .p1 mtest at @s store success score .ok mtest if entity @e[tag=mtest.p1,distance=..1.3]
function mtest:pass_if {name:"players are pulled back into place"}
