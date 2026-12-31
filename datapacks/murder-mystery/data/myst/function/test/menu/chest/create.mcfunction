# Called by an admin, where the chest should go. Its screen is a grid of characters that anyone can click.
# Don't put items in it, because they get deleted.
execute unless block ~ ~ ~ #minecraft:replaceable run return run tellraw @s "Stand somewhere empty first"
setblock ~ ~ ~ minecraft:chest{CustomName:"Choose a character"}
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function myst:test/menu/chest/init
