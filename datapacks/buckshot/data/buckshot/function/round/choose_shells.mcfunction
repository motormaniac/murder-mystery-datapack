# Called to pick the shells for a load, with at least one live and one blank.
scoreboard players operation .min buckshot = .shells_min buckshot.global
scoreboard players operation .max buckshot = .shells_max buckshot.global
execute if score .shells_min buckshot.setting matches 2..8 run scoreboard players operation .min buckshot = .shells_min buckshot.setting
execute if score .shells_max buckshot.setting matches 2..8 run scoreboard players operation .max buckshot = .shells_max buckshot.setting
execute if score .max buckshot < .min buckshot run scoreboard players operation .max buckshot = .min buckshot

scoreboard players operation .size buckshot = .max buckshot
scoreboard players operation .size buckshot -= .min buckshot
scoreboard players add .size buckshot 1
function buckshot:roll
scoreboard players operation .total buckshot = .roll buckshot
scoreboard players operation .total buckshot += .min buckshot

scoreboard players operation .size buckshot = .total buckshot
scoreboard players remove .size buckshot 1
function buckshot:roll
scoreboard players operation .live buckshot.game = .roll buckshot
scoreboard players add .live buckshot.game 1
scoreboard players operation .blank buckshot.game = .total buckshot
scoreboard players operation .blank buckshot.game -= .live buckshot.game

data modify storage buckshot:game shells set value []
scoreboard players operation .live_left buckshot = .live buckshot.game
scoreboard players operation .left buckshot = .total buckshot
function buckshot:round/add_shell
