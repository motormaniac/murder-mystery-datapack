# Called as the text in front of a seat.
execute unless entity @e[tag=buckshot.shown_seat,tag=buckshot.taken] run return run data modify entity @s text set value {text:""}
data modify entity @s text set value [{nbt:"data.name",entity:"@e[tag=buckshot.shown_seat]",interpret:true},{nbt:"bolts",storage:"buckshot:text",interpret:true}]
