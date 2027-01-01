# Called as a choice that was just clicked. The player is tagged myst.booth_user.
execute store success score .was_picked myst if entity @s[tag=myst.picked]
execute if score .was_picked myst matches 1 run tag @s remove myst.picked
execute if score .was_picked myst matches 0 run tag @s add myst.picked
function myst:booth/draw
execute if score .was_picked myst matches 0 as @a[tag=myst.booth_user] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.6 1.6
execute if score .was_picked myst matches 1 as @a[tag=myst.booth_user] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.6 0.8
