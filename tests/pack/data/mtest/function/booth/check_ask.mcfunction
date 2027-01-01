# Called a few ticks after the first question.
execute store result score .n mtest if entity @e[tag=myst.choice]
execute store success score .ok mtest if score .n mtest matches 22
function mtest:pass_if {name:"each player gets 11 choices"}
execute store success score .ok mtest unless entity @e[tag=myst.choice,tag=myst.character] unless entity @e[tag=myst.option]
function mtest:pass_if {name:"choices are not characters, and option tags are cleaned up"}
scoreboard players operation .p1 mtest = @e[tag=mtest.p1,limit=1] myst.booth
scoreboard players operation .p2 mtest = @e[tag=mtest.p2,limit=1] myst.booth
execute store success score .ok mtest unless score .p1 mtest = .p2 mtest
function mtest:pass_if {name:"players get different booths"}
function mtest:booth/find
execute store success score .ok mtest at @e[tag=mtest.ca] if items entity @e[tag=mtest.ca] armor.head leather_helmet if data entity @e[tag=mtest.ca,limit=1] active_effects[{id:"minecraft:invisibility"}]
function mtest:pass_if {name:"choices copy armor and invisibility"}
execute as @e[tag=myst.booth_label] run function mtest:booth/print_label with entity @s
execute as @e[tag=myst.booth_title] run function mtest:booth/print_label with entity @s
