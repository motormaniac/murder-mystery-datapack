# Called after someone else broke a placed block and built something in its place.
execute if block 8 101 8 stone unless entity @e[type=marker,tag=freeze.block,x=8.5,y=101.5,z=8.5,distance=..0.1] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"blocks broken early stop being tracked"}
setblock 8 101 8 air
