# Called as a player who has to choose characters. Tag the characters they can choose myst.option first.
# Moves them into a free booth if they aren't in one. Once they answer, they're tagged myst.answered and their picks are saved by choice/save.
# Takes:
# - question: a number, so picks for different questions stay separate
# - picks: how many characters they have to choose
# - skip: "random" or "none", for what skipping does
# - title: the question, without any double quotes
# To choose for another character, such as an NPC they control, set the player's myst.chooser to its ID first.
execute if entity @s[tag=myst.in_booth] unless score @s myst.booth_session = #booth_session myst run function myst:booth/leave
execute unless entity @s[tag=myst.in_booth] run function myst:booth/enter
execute unless entity @s[tag=myst.in_booth] run tag @e remove myst.option
execute unless entity @s[tag=myst.in_booth] run return run tellraw @a ["No free booth for ",{selector:"@s"}]

execute unless score @s myst.chooser matches 1.. run scoreboard players operation @s myst.chooser = @s myst.id
$scoreboard players set @s myst.question $(question)
$scoreboard players set @s myst.picks_needed $(picks)
$data modify storage myst:booth ask set value {title:"$(title)",skip:"$(skip)"}
execute store success score @s myst.skip_random if data storage myst:booth ask{skip:"random"}
tag @s remove myst.answered

tag @s add myst.booth_user
function myst:booth/find_parts
function myst:booth/clear
execute at @e[type=minecraft:marker,tag=myst.booth_spot,tag=myst.here,limit=1] run function myst:booth/fill
tag @e remove myst.option
tag @s remove myst.booth_user
