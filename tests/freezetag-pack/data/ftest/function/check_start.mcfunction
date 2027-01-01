# Called once the fake players have been in the game for a tick.
execute store result score .n ftest if entity @e[tag=ftest.player,team=freeze.hider]
execute if score .n ftest matches 3 if entity @e[tag=ftest.s,team=freeze.seeker] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone but the seeker is a hider"}
execute store result score .n ftest if entity @e[tag=ftest.player,predicate=freeze:protected]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone has full resistance"}
execute store result score .n ftest if entity @e[tag=ftest.player,predicate=freeze:night_vision]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone has night vision"}
execute store result score .n ftest if entity @e[tag=ftest.player,predicate=freeze:saturation]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"everyone has saturation"}
execute store result score .n ftest if entity @e[tag=ftest.player,nbt={active_effects:[{id:"minecraft:resistance",show_particles:0b},{id:"minecraft:night_vision",show_particles:0b},{id:"minecraft:saturation",show_particles:0b}]}]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"effects have no particles"}
execute store result score .n ftest if entity @e[tag=ftest.player,nbt={active_effects:[{id:"minecraft:resistance",duration:-1},{id:"minecraft:night_vision",duration:-1},{id:"minecraft:saturation",duration:-1}]}]
execute if score .n ftest matches 4 run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"every effect is infinite, even if it started as a timed one"}
