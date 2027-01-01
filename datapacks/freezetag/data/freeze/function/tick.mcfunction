# Called by the server every tick.
# Clean up players who were offline when their round ended.
execute as @e[tag=freeze.player] unless score @s freeze.session = .session freeze.global run function freeze:player/leave
execute unless score .running freeze.global matches 1 run return 0

execute as @a[tag=!freeze.player] run function freeze:player/join

# Dying or drinking milk removes effects, so keep checking for them.
execute as @e[tag=freeze.player] unless predicate freeze:protected run effect give @s minecraft:resistance infinite 4 true
execute as @e[tag=freeze.player] unless predicate freeze:night_vision run effect give @s minecraft:night_vision infinite 0 true
execute as @e[tag=freeze.player] unless predicate freeze:saturation run effect give @s minecraft:saturation infinite 0 true
# Only seekers are invisible, including when teams change. Their particles are the only ones left on, so they can be spotted.
execute as @e[tag=freeze.player,team=freeze.seeker] unless predicate freeze:invisible run effect give @s minecraft:invisibility infinite 0
execute as @e[tag=freeze.player,team=!freeze.seeker,predicate=freeze:invisible] run effect clear @s minecraft:invisibility
execute as @e[tag=freeze.frozen] unless predicate freeze:held run function freeze:hider/hold
# A frozen hider can be moved to the seekers with /team.
execute as @e[tag=freeze.frozen,team=!freeze.hider] run function freeze:hider/release

execute as @a[tag=freeze.player] run function freeze:kit/tick
# Dropped kit items would pile up, since they're replaced right away.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{freeze:{kit:1b}}] run kill @s

execute if score .reset_in freeze.global matches 1.. run return run function freeze:round/countdown
function freeze:powerup/tick
# Dead players are only found by @a, and still count as free.
execute if entity @e[tag=freeze.player,team=freeze.hider] unless entity @e[tag=freeze.player,team=freeze.hider,tag=!freeze.frozen] unless entity @a[tag=freeze.player,team=freeze.hider,tag=!freeze.frozen] run function freeze:round/win
