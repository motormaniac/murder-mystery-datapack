# Called when a player's turn starts.
kill @e[tag=buckshot.shell]
execute unless entity @e[tag=buckshot.active,tag=buckshot.alive] run return run function buckshot:turn/advance
execute if entity @e[tag=buckshot.active,scores={buckshot.skip=1}] run return run function buckshot:turn/skip
tellraw @a[tag=buckshot.player] [{text:"It's ",color:"gray"},{entity:"@e[tag=buckshot.active]",nbt:"data.name",interpret:true},{text:"'s turn",color:"gray"}]
function buckshot:turn/continue
