# Called after two quick clicks on NPC A.
execute store result score .n mtest if entity @e[tag=myst.picked]
execute store success score .ok mtest if entity @e[tag=mtest.ca,tag=myst.picked] if score .n mtest matches 1
function mtest:pass_if {name:"aiming and punching picks only that choice, and a click too soon is ignored"}
execute as @e[tag=myst.booth_label,tag=mtest.in1] run function mtest:booth/print_label with entity @s
