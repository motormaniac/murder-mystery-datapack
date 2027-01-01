# Called during the game. Hider C places a block where they're aiming, then one behind them, with arena wool in the way.
# Punches knock them around, so put them back first.
tp @e[tag=ftest.c] 8 100 5 0 0
setblock 8 101 7 white_wool
setblock 8 101 8 mushroom_stem
execute as @e[tag=ftest.c] at @s run function freeze:block/place
execute if block 8 101 8 white_wool run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"finds a block placed where the player is aiming"}
setblock 7 98 2 mushroom_stem
execute as @e[tag=ftest.c] at @s run function freeze:block/place
execute if block 7 98 2 white_wool run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"finds a block placed anywhere in reach"}
execute store result score .n ftest if entity @e[type=marker,tag=freeze.block]
execute if score .n ftest matches 2 if entity @e[type=marker,tag=freeze.block,x=8.5,y=101.5,z=8.5,distance=..0.1,scores={freeze.breaks_in=600}] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"each placed block lasts 30 seconds"}
