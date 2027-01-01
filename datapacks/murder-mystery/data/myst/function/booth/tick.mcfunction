# Called as and at each player in a booth, every tick.
# The booths may have closed while they were offline.
execute unless score @s myst.booth_session = #booth_session myst run return run function myst:booth/leave

tag @s add myst.booth_user
function myst:booth/find_parts
execute store result score .now myst run time query gametime

execute store result storage myst:booth leash.blocks double 0.1 run scoreboard players get .booth_leash myst.global
execute at @e[type=minecraft:marker,tag=myst.booth_spot,tag=myst.here,limit=1] run function myst:booth/leash with storage myst:booth leash

execute unless entity @s[tag=myst.answered] at @s run function myst:booth/aim
execute unless entity @s[tag=myst.answered] run function myst:booth/check_click
execute unless entity @s[tag=myst.answered] if score .now myst >= @s myst.booth_end run function myst:booth/time_up

scoreboard players operation .beat myst = .now myst
scoreboard players operation .beat myst %= .booth_refresh myst.global
execute if score .beat myst matches 0 run function myst:booth/refresh

tag @s remove myst.booth_user
