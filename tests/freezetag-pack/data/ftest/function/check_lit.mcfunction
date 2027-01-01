# Called a few ticks after the creeper spawned, with no players near it.
execute if entity @e[type=creeper,nbt={powered:1b,ignited:1b,Fuse:10s}] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"creeper eggs make charged creepers that are already lit"}
