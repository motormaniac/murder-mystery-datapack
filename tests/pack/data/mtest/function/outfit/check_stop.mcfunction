# Called after the head test stops.
execute store success score .ok mtest unless entity @e[tag=myst.dressed] unless entity @e[tag=myst.name_tag]
execute as @e[tag=myst.character] if items entity @s armor.* * run scoreboard players set .ok mtest 0
function mtest:pass_if {name:"stopping the head test removes heads and armor"}
