# Called as a player being asked a question, where they stand in their empty booth.
# Summoned things are tagged myst.new until the end.

execute store result score .options myst if entity @e[tag=myst.option]
# With too few characters there's nothing to choose, so they only confirm.
execute if score .options myst < @s myst.picks_needed run scoreboard players set @s myst.picks_needed 0
execute if score @s myst.picks_needed matches 0 run tag @e remove myst.option
execute if score @s myst.picks_needed matches 0 run scoreboard players set .options myst 0

scoreboard players set .index myst 0
execute as @e[tag=myst.option] run function myst:booth/add_choice

# Datapacks can't see a punch at empty air, so this invisible box in front of the player catches every click.
summon minecraft:interaction ~ ~-0.5 ~2.2 {Tags:["myst.booth_part","myst.new","myst.booth_catcher"],width:3f,height:4f,response:true}

execute store result storage myst:booth place.z double 0.1 run scoreboard players get .booth_button_distance myst.global
function myst:booth/place_buttons with storage myst:booth place

function myst:booth/write_title

scoreboard players operation @e[tag=myst.new] myst.booth = @s myst.booth
tag @e[tag=myst.new] add myst.here
tag @e[tag=myst.new] remove myst.new
execute as @e[tag=myst.aimable,tag=myst.here] run function myst:booth/draw
