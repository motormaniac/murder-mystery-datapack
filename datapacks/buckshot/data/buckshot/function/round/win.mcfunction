# Called as the seat that won the round.
scoreboard players add @s buckshot.wins 1
tellraw @a[tag=buckshot.player] [{entity:"@s",nbt:"data.name",interpret:true},{text:" wins the round. Rounds won: ",color:"gold"},{score:{name:"@s",objective:"buckshot.wins"},color:"gold"}]
title @a[tag=buckshot.player] times 5 60 10
title @a[tag=buckshot.player] subtitle {text:"wins the round",color:"gold"}
title @a[tag=buckshot.player] title {entity:"@s",nbt:"data.name",interpret:true}
execute as @a[tag=buckshot.player] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
