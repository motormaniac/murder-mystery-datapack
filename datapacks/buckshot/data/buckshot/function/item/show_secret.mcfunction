# Called as and at the player who learned something.
title @s times 5 50 10
title @s title {text:""}
title @s subtitle {storage:"buckshot:text",nbt:"secret",interpret:true}
tellraw @s {storage:"buckshot:text",nbt:"secret",interpret:true}
playsound minecraft:item.spyglass.use master @s ~ ~ ~ 1 1
