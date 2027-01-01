# Called as and at a player in a booth, every tick until they answer. Highlights the choice or button they're looking at.
scoreboard players operation .steps myst = .booth_aim_steps myst.global
execute anchored eyes positioned ^ ^ ^ run function myst:booth/aim_step

# Only redraw when the target changes.
tag @e[tag=myst.aimed,tag=myst.here,tag=!myst.hit] add myst.unaimed
tag @e[tag=myst.unaimed] remove myst.aimed
execute as @e[tag=myst.unaimed] run function myst:booth/draw
tag @e[tag=myst.unaimed] remove myst.unaimed
tag @e[tag=myst.hit,tag=!myst.aimed] add myst.newly_aimed
tag @e[tag=myst.hit] add myst.aimed
execute as @e[tag=myst.newly_aimed] run function myst:booth/draw
tag @e[tag=myst.newly_aimed] remove myst.newly_aimed
tag @e[tag=myst.hit] remove myst.hit
