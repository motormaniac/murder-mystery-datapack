# Called to empty a booth. Everything in it is tagged myst.here.
# Move things out of sight first, so nobody sees the mannequins die.
execute as @e[tag=myst.booth_part,tag=myst.here] at @s run tp @s ~ ~-1000 ~
kill @e[tag=myst.booth_part,tag=myst.here]
