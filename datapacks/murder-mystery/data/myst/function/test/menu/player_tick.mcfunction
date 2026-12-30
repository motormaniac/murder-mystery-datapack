# Called as and at each player who is still choosing, every tick.
execute unless score @s myst.pick matches 0 run return run function myst:test/menu/answer
execute if score @s myst.menu matches 1.. run function myst:test/menu/open
