# Called once for each random load.
function buckshot:round/choose_shells
execute store result score .n btest if data storage buckshot:game shells[]
execute store result score .l btest if data storage buckshot:game shells[{live:1b}]
execute unless score .l btest = .live buckshot.game run scoreboard players add .bad btest 1
execute if score .l btest matches 0 run scoreboard players add .bad btest 1
execute if score .l btest = .n btest run scoreboard players add .bad btest 1
scoreboard players operation .low btest < .n btest
scoreboard players operation .high btest > .n btest
execute store result score .first btest run data get storage buckshot:game shells[0].live
execute if score .first btest matches 1 run scoreboard players add .live_first btest 1
scoreboard players remove .tries btest 1
execute if score .tries btest matches 1.. run function btest:random_load
