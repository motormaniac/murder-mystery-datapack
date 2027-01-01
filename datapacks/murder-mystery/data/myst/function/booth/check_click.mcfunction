# Called as a player in a booth, every tick until they answer. Checks whether they punched or right-clicked.
execute store success score .clicked myst if data entity @e[tag=myst.booth_catcher,tag=myst.here,limit=1] attack
execute if score .clicked myst matches 0 store success score .clicked myst if data entity @e[tag=myst.booth_catcher,tag=myst.here,limit=1] interaction
execute if score .clicked myst matches 0 run return 0
data remove entity @e[tag=myst.booth_catcher,tag=myst.here,limit=1] attack
data remove entity @e[tag=myst.booth_catcher,tag=myst.here,limit=1] interaction

# Holding right click clicks again every few ticks, and some devices send a punch and a right click together. Count those as one.
execute store success score .ready myst if score .now myst >= @s myst.click_ready
scoreboard players operation @s myst.click_ready = .now myst
scoreboard players operation @s myst.click_ready += .booth_click_gap myst.global
execute if score .ready myst matches 0 run return 0

execute as @e[tag=myst.choice,tag=myst.aimed,tag=myst.here] run function myst:booth/toggle
execute if entity @e[tag=myst.booth_confirm,tag=myst.aimed,tag=myst.here] run return run function myst:booth/confirm
execute if entity @e[tag=myst.booth_skip,tag=myst.aimed,tag=myst.here] run function myst:booth/skip
