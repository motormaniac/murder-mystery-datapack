# Called by the server when the countdown after a win ends. Resets everyone and picks new seekers.
# Keep the same number of seekers, or 1 if they all left.
execute store result score .seekers freeze if entity @e[tag=freeze.player,team=freeze.seeker]
execute unless score .seekers freeze matches 1.. run scoreboard players set .seekers freeze 1
execute store result storage freeze:round seekers int 1 run scoreboard players get .seekers freeze
tag @e[tag=freeze.player,team=freeze.seeker] add freeze.was_seeker

# Dead players are only found by @a.
scoreboard players add .session freeze.global 1
execute as @e[tag=freeze.player] run function freeze:player/reset
execute as @a[tag=freeze.player] run function freeze:player/reset

function freeze:powerup/reset
function freeze:round/pick_seekers with storage freeze:round
tag @e remove freeze.was_seeker

title @a reset
title @a title ["New seeker: ",{selector:"@e[tag=freeze.player,team=freeze.seeker]"}]
execute as @a[tag=freeze.player] run function freeze:player/show_role
