# Called where each player will stand in their booth, once for every booth.
forceload add ~-8 ~-3 ~8 ~14
fill ~-8 ~-1 ~-3 ~8 ~12 ~14 minecraft:gray_concrete hollow
fill ~-7 ~ ~-2 ~7 ~11 ~13 minecraft:light[level=12]
# Low walls that keep the player in place without blocking their view.
fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:barrier
# Standing on a trapdoor raises the player a little, so the low walls don't block the view of anyone's feet.
setblock ~ ~ ~ minecraft:iron_trapdoor[half=bottom,open=false]

# New markers can't be found until their chunk finishes loading, so they get their number when first used.
summon minecraft:marker ~ ~0.1875 ~ {Tags:["myst.booth_spot"]}

scoreboard players add .number myst 1
execute if score .number myst <= .booth_count myst.global run function myst:booth/build_next with storage myst:booth build
