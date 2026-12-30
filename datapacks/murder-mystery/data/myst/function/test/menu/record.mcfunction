# Called as a player whose pick is a real character, tagged myst.choice. Takes both of their IDs.
$execute if score .$(player)_$(character) myst.picked matches 1 run return 0
$scoreboard players set .$(player)_$(character) myst.picked 1
scoreboard players add @s myst.picks 1
tellraw @s ["Pick ",{score:{name:"@s",objective:"myst.picks"}},": ",{selector:"@e[tag=myst.choice]"}]
