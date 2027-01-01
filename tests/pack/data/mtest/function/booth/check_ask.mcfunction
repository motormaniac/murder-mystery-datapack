# Called a few ticks after the first question.
execute store result score .n mtest if entity @e[tag=myst.choice]
execute store success score .ok mtest if score .n mtest matches 26
function mtest:pass_if {name:"each player gets 13 choices"}
execute store success score .ok mtest unless entity @e[tag=myst.choice,tag=myst.character] unless entity @e[tag=myst.option]
function mtest:pass_if {name:"choices are not characters, and option tags are cleaned up"}
scoreboard players operation .p1 mtest = @e[tag=mtest.p1,limit=1] myst.booth
scoreboard players operation .p2 mtest = @e[tag=mtest.p2,limit=1] myst.booth
execute store success score .ok mtest unless score .p1 mtest = .p2 mtest
function mtest:pass_if {name:"players get different booths"}
function mtest:booth/find
execute store success score .ok mtest at @e[tag=mtest.ca] if data block ~ ~ ~ profile{name:"MHF_Pig"}
function mtest:pass_if {name:"choices show the head a character is wearing"}
execute store success score .ok mtest at @e[tag=mtest.cb] if data block ~ ~ ~ profile{name:"MHF_Cow"}
function mtest:pass_if {name:"characters without a head item show their own skin"}
scoreboard players set .n mtest 0
execute at @e[tag=myst.choice] if block ~ ~ ~ player_head run scoreboard players add .n mtest 1
execute store success score .ok mtest if score .n mtest matches 26
function mtest:pass_if {name:"every choice has a head block"}
execute as @e[tag=myst.booth_label] run function mtest:booth/print_label with entity @s
execute as @e[tag=myst.booth_title] run function mtest:booth/print_label with entity @s
