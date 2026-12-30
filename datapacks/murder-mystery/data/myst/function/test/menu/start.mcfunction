# Called by an admin who wants to test menus on every player. Each player picks several characters, one at a time.
scoreboard players reset * myst.picked
execute as @a at @s run function myst:test/menu/join
