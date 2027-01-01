# Called as a player in a booth, every tick until they answer. Checks whether they punched or right-clicked a choice or button.
scoreboard players set .slot myst 0
execute as @e[tag=myst.booth_hitbox,tag=myst.here] if data entity @s attack run function myst:booth/read_click
execute as @e[tag=myst.booth_hitbox,tag=myst.here] if data entity @s interaction run function myst:booth/read_click
execute if score .slot myst matches 0 run return 0

# Holding right click clicks again every few ticks, and some devices send a punch and a right click together. Count those as one.
execute store success score .ready myst if score .now myst >= @s myst.click_ready
scoreboard players operation @s myst.click_ready = .now myst
scoreboard players operation @s myst.click_ready += .booth_click_gap myst.global
execute if score .ready myst matches 0 run return 0

execute if score .slot myst matches -1 run return run function myst:booth/confirm
execute if score .slot myst matches -2 run return run function myst:booth/skip
scoreboard players operation .clicked myst = .slot myst
execute as @e[tag=myst.choice,tag=myst.here] if score @s myst.booth_slot = .clicked myst run function myst:booth/toggle
