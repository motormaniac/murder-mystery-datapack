# Called to empty a booth. Everything in it is tagged myst.here.
execute at @e[tag=myst.choice,tag=myst.here] run setblock ~ ~ ~ minecraft:light[level=12]
kill @e[tag=myst.booth_part,tag=myst.here]
