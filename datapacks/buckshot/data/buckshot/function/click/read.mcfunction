# Called as a box that was punched or right-clicked. Takes which of those it was, and how to find who did it.
execute store result storage buckshot:click args.seat int 1 run scoreboard players get @s buckshot.seat
$data modify storage buckshot:click player set from entity @s $(kind).player
$execute if score .clicked buckshot matches 0 if entity @s[tag=buckshot.sit_box] on $(relation) run tag @s add buckshot.clicker
data remove entity @s attack
data remove entity @s interaction
execute if score .clicked buckshot matches 1 run return 0
execute if entity @s[tag=buckshot.sit_box] run scoreboard players set .clicked buckshot 1
execute if entity @s[tag=buckshot.sit_box] as @e[tag=buckshot.clicker,limit=1] at @s run function buckshot:lobby/sit with storage buckshot:click args
tag @e[tag=buckshot.clicker] remove buckshot.clicker
execute if entity @s[tag=buckshot.sit_box] run return 0

# Only the player the button belongs to can use it.
function buckshot:click/find_seat with storage buckshot:click args
data modify storage buckshot:click owner set from entity @e[tag=buckshot.clicked_seat,limit=1] data.player
execute store success score .different buckshot run data modify storage buckshot:click owner set from storage buckshot:click player
execute if score .different buckshot matches 0 run function buckshot:click/accept
tag @e[tag=buckshot.clicked_seat] remove buckshot.clicked_seat
