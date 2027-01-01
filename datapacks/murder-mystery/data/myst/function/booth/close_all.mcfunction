# Called when a choosing phase ends. Empties every booth and moves everyone out. Anyone offline is moved when they rejoin.
# Unfinished answers are lost, so wait until everyone is tagged myst.answered.
execute as @e[tag=myst.in_booth] run function myst:booth/leave
tag @e[tag=myst.booth_part] add myst.here
function myst:booth/clear
tag @e[type=minecraft:marker,tag=myst.booth_spot] remove myst.booth_taken
scoreboard players add #booth_session myst 1
