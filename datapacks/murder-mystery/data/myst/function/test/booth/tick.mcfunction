# Called every tick during the booth test. It schedules itself, so the real game never calls it.
execute as @a[tag=myst.booth_test,tag=myst.answered] if score @s myst.test_step matches 1..3 run function myst:test/booth/next
execute unless entity @a[tag=myst.booth_test,scores={myst.test_step=..3}] run return run function myst:test/booth/stop
schedule function myst:test/booth/tick 1t
