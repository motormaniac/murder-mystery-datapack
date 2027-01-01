# Called by the server every tick between a win and the next round. Updates the countdown once per second.
scoreboard players set .second freeze 20
scoreboard players operation .part freeze = .reset_in freeze.global
scoreboard players operation .part freeze %= .second freeze
execute unless score .part freeze matches 0 run return 0

scoreboard players operation .left freeze = .reset_in freeze.global
scoreboard players operation .left freeze /= .second freeze
title @a times 0 30 0
title @a subtitle ["Choose new seeker in ",{score:{name:".left",objective:"freeze"}},"..."]
title @a title {text:"Seekers win!",color:"red"}
