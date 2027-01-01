# Called as a player in a booth, several times a second. Everything here is only shown to them.
# Particles mark picks instead of glowing, because other booths could see glowing through walls.
execute at @e[tag=myst.choice,tag=myst.picked,tag=myst.here] run particle minecraft:dust{color:[0.3,1.0,0.3],scale:0.5} ~ ~0.25 ~ 0.2 0.2 0.2 0 3 force @s

execute if score @s myst.message_until > .now myst run return 0
execute if entity @s[tag=myst.answered] run return run title @s actionbar "Waiting for everyone else"
execute store result score .picked myst if entity @e[tag=myst.choice,tag=myst.picked,tag=myst.here]
scoreboard players operation .seconds myst = @s myst.booth_end
scoreboard players operation .seconds myst -= .now myst
scoreboard players set .twenty myst 20
scoreboard players operation .seconds myst /= .twenty myst
title @s actionbar [{score:{name:".picked",objective:"myst"}}," of ",{score:{name:"@s",objective:"myst.picks_needed"}}," ticked · ",{score:{name:".seconds",objective:"myst"}},"s"]
