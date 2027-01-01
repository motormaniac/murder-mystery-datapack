# Called at the current player's seat. Makes a button for each seat tagged buckshot.choice. Takes its text and what it does.
execute store result score .count buckshot if entity @e[tag=buckshot.choice]
# They're 0.9 blocks apart and centered, in hundredths of a block.
scoreboard players operation .x buckshot = .count buckshot
scoreboard players set .spacing buckshot 45
scoreboard players operation .x buckshot *= .spacing buckshot
scoreboard players remove .x buckshot 45
$data modify storage buckshot:text button set value {verb:"$(verb)",action:$(action),color:"$(color)"}
# Go around the table, so the buttons are in the same order as the players.
scoreboard players operation .seat buckshot = @s buckshot.seat
function buckshot:turn/draw_next_target
