# Show everyone you've shaken hands with this round
tellraw @s ["Unique handshakes: ",{"score":{"name":"@s","objective":"myst.shakes"}}]
tag @s add myst.viewer
scoreboard players operation #a myst.var = @s myst.id
execute as @e[scores={myst.id=1..},tag=!myst.viewer] run function myst:debug/list_one
tag @s remove myst.viewer
