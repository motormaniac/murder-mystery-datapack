# Called to click a random button for whoever's turn it is.
execute unless score .playing buckshot.game matches 1 run return 0
execute store result score .n btest if entity @e[tag=buckshot.box]
execute if score .n btest matches 0 run say FAIL the game got stuck with nothing to click
scoreboard players add .clicks btest 1
execute as @e[tag=buckshot.box,sort=random,limit=1] run tag @s add btest.pick
scoreboard players operation .action buckshot = @e[tag=btest.pick,limit=1] buckshot.action
scoreboard players operation .target buckshot = @e[tag=btest.pick,limit=1] buckshot.target
tag @e[tag=btest.pick] remove btest.pick
function buckshot:click/run
function btest:flush
