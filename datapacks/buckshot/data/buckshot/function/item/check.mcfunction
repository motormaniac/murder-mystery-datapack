# Called before the current player uses the item in .type buckshot. Sets .usable buckshot, and tells them why if it's 0.
scoreboard players set .usable buckshot 1
execute if score .type buckshot matches 4 if score .sawn buckshot.game matches 1 run function buckshot:item/refuse {why:"The shotgun is already sawn off"}
execute if score .type buckshot matches 5 unless entity @e[tag=buckshot.alive,tag=!buckshot.active,scores={buckshot.skip=0}] run function buckshot:item/refuse {why:"Everyone else is already skipping a turn"}
execute if score .type buckshot matches 10 unless entity @e[tag=buckshot.alive,tag=!buckshot.active,scores={buckshot.skip=0}] run function buckshot:item/refuse {why:"Everyone else is already skipping a turn"}
execute if score .type buckshot matches 8 run function buckshot:item/find_stealable
execute if score .type buckshot matches 8 unless entity @e[tag=buckshot.stealable] run function buckshot:item/refuse {why:"There's nothing you could steal and use"}
tag @e[tag=buckshot.stealable] remove buckshot.stealable
