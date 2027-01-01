# Called as and at a player in a booth, every tick until they answer. Highlights the choice or button in the middle of their screen.
# This is only a guide. Clicks are detected by the boxes, so phones can tap anywhere on the screen.
scoreboard players operation .steps myst = .booth_aim_steps myst.global
execute anchored eyes positioned ^ ^ ^ run function myst:booth/aim_step

# Go from the box that was hit to the choice or button it covers.
scoreboard players set .slot myst 0
execute as @e[tag=myst.hit] run scoreboard players operation .slot myst = @s myst.booth_slot
tag @e[tag=myst.hit] remove myst.hit

# Only redraw when the target changes.
execute as @e[tag=myst.target,tag=myst.aimed,tag=myst.here] unless score @s myst.booth_slot = .slot myst run tag @s add myst.unaimed
execute as @e[tag=myst.target,tag=!myst.aimed,tag=myst.here] if score @s myst.booth_slot = .slot myst run tag @s add myst.newly_aimed
tag @e[tag=myst.unaimed] remove myst.aimed
tag @e[tag=myst.newly_aimed] add myst.aimed
execute as @e[tag=myst.unaimed] run function myst:booth/draw
execute as @e[tag=myst.newly_aimed] run function myst:booth/draw
tag @e[tag=myst.unaimed] remove myst.unaimed
tag @e[tag=myst.newly_aimed] remove myst.newly_aimed
