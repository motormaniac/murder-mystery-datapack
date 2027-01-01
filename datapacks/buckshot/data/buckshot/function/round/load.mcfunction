# Called at the start of each round, and whenever the shotgun is empty. Deals items, then shows the shells.
execute as @e[type=minecraft:marker,tag=buckshot.alive] run function buckshot:item/deal
function buckshot:round/choose_shells
function buckshot:round/show_shells
scoreboard players operation .wait buckshot.game = .show_delay buckshot.global
data modify storage buckshot:game next set value "round/hide_shells"
