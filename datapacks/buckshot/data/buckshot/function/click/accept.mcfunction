# Called as a button clicked by its own player, whose seat is tagged buckshot.clicked_seat.
execute store success score .ready buckshot if score .now buckshot >= @e[tag=buckshot.clicked_seat,limit=1] buckshot.click_ready
scoreboard players operation @e[tag=buckshot.clicked_seat] buckshot.click_ready = .now buckshot
scoreboard players operation @e[tag=buckshot.clicked_seat] buckshot.click_ready += .click_gap buckshot.global
execute if score .ready buckshot matches 0 run return 0
execute if score @s buckshot.action matches 0 run return 0
scoreboard players set .clicked buckshot 1
scoreboard players operation .action buckshot = @s buckshot.action
scoreboard players operation .target buckshot = @s buckshot.target
execute as @a[tag=buckshot.player] at @s run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.4 1.2
function buckshot:click/run
