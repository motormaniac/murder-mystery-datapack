# Called as and at a player who was tapped. The player who tapped them is tagged freeze.tapper.
# Seekers freeze hiders, and hiders who aren't frozen unfreeze the ones who are. Any other tap does nothing.
execute unless entity @s[team=freeze.hider] run return 0
execute if entity @s[tag=freeze.frozen] if entity @e[tag=freeze.tapper,tag=!freeze.frozen,team=freeze.hider] run return run function freeze:hider/unfreeze
execute if entity @s[tag=!freeze.frozen] if entity @e[tag=freeze.tapper,team=freeze.seeker] run function freeze:hider/try_freeze
