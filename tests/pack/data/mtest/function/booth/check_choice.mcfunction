# Called to check that an NPC can choose without a booth.
tag @e[tag=mtest.npc] add myst.option
function myst:choice/random {picks:2}
tag @e remove myst.option
execute store result storage mtest:t args.chooser int 1 run scoreboard players get @e[tag=mtest.c,limit=1] myst.id
data modify storage mtest:t args.question set value 6
data modify storage mtest:t args.picks set value 2
function myst:choice/save with storage mtest:t args
function mtest:booth/count_saved {tag:"mtest.c",question:6}
execute store success score .ok mtest if score .n mtest matches 2
function mtest:pass_if {name:"an NPC can choose without a booth"}
tag @e[tag=mtest.a] add myst.chosen
function myst:choice/save with storage mtest:t args
function mtest:booth/count_saved {tag:"mtest.c",question:6}
execute store success score .ok mtest if score .n mtest matches 0 unless entity @e[tag=myst.chosen]
function mtest:pass_if {name:"saving the wrong number of picks is refused"}
