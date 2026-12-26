scoreboard players add #now myst.var 1
execute as @a unless score @s myst.id matches 1.. run function myst:player/init

# Once a second, so respawned players are covered too
scoreboard players operation #second myst.var = #now myst.var
scoreboard players operation #second myst.var %= #20 myst.var
execute if score #second myst.var matches 0 as @a run function myst:player/protect
execute if score #second myst.var matches 0 as @e[type=mannequin,tag=myst.npc] run function myst:player/protect

execute as @e[type=mannequin,tag=myst.npc,scores={myst.reply=0..}] at @s run function myst:npc/reply_tick
