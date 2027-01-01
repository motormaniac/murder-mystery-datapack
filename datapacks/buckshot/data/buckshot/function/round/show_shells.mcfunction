# Called once the shells are picked. Shows how many of each there are, but not their order.
scoreboard players set .index buckshot 0
scoreboard players operation .total buckshot = .live buckshot.game
scoreboard players operation .total buckshot += .blank buckshot.game
execute at @e[type=minecraft:marker,tag=buckshot.table] run function buckshot:round/show_shell
title @a[tag=buckshot.player] times 5 60 10
title @a[tag=buckshot.player] title {text:""}
title @a[tag=buckshot.player] subtitle [{score:{name:".live",objective:"buckshot.game"},color:"red"},{text:" live, ",color:"red"},{score:{name:".blank",objective:"buckshot.game"},color:"gray"},{text:" blank",color:"gray"}]
tellraw @a[tag=buckshot.player] [{text:"Loading "},{score:{name:".live",objective:"buckshot.game"},color:"red"},{text:" live",color:"red"},{text:" and "},{score:{name:".blank",objective:"buckshot.game"},color:"gray"},{text:" blank",color:"gray"},{text:" in a random order"}]
execute as @a[tag=buckshot.player] at @s run playsound minecraft:block.amethyst_block.place master @s ~ ~ ~ 1 0.8
