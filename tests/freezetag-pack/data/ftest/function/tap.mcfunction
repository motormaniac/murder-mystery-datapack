# Called when one fake player should punch another. Takes the letters they're tagged with.
# Mannequins don't earn advancements, so run what a punch would.
$execute as @e[tag=ftest.$(to)] run damage @s 1 minecraft:player_attack by @e[tag=ftest.$(from),limit=1]
$execute as @e[tag=ftest.$(from)] run function freeze:tap/punch
