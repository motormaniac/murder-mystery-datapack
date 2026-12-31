# Called as each character, at a menu chest being drawn. Icons go in the middle 7 slots of the second and third rows.
execute if score .count myst matches 14.. run return 0
function myst:test/menu/read_name
execute store result storage myst:menu icon.id int 1 run scoreboard players get @s myst.id
data modify storage myst:menu icon.name set value {text:"",extra:[]}
data modify storage myst:menu icon.name.extra append from storage myst:menu name

scoreboard players operation .slot myst = .count myst
scoreboard players add .slot myst 10
execute if score .count myst matches 7.. run scoreboard players add .slot myst 2
execute store result storage myst:menu icon.slot int 1 run scoreboard players get .slot myst

# Use the color they're wearing, or the next one if the outfit test isn't running.
scoreboard players set .colors myst 12
scoreboard players operation .color myst = .count myst
execute if entity @s[tag=myst.dressed] run scoreboard players operation .color myst = @s myst.color
scoreboard players operation .color myst %= .colors myst
execute store result storage myst:menu icon.index int 1 run scoreboard players get .color myst
function myst:test/menu/chest/pick_color with storage myst:menu icon

function myst:test/menu/chest/place_icon with storage myst:menu icon
scoreboard players add .count myst 1
