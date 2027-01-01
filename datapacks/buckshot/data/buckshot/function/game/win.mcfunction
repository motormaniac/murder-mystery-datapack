# Called when the seat tagged buckshot.winner has won the game.
function buckshot:panel/clear
scoreboard players set .round_over buckshot.game 1
tellraw @a[tag=buckshot.player] [{entity:"@e[tag=buckshot.winner]",nbt:"data.name",interpret:true},{text:" wins the game!",color:"gold",bold:true}]
title @a[tag=buckshot.player] times 5 70 20
title @a[tag=buckshot.player] subtitle {text:"wins the game!",color:"gold"}
title @a[tag=buckshot.player] title {entity:"@e[tag=buckshot.winner]",nbt:"data.name",interpret:true}
execute as @a[tag=buckshot.player] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @e[tag=buckshot.winner] run particle minecraft:totem_of_undying ~ ~1.2 ~ 0.4 0.6 0.4 0.3 60
tag @e[tag=buckshot.winner] remove buckshot.winner
scoreboard players operation .wait buckshot.game = .win_delay buckshot.global
data modify storage buckshot:game next set value "game/finish"
