# Called as a choice or button in a booth whenever its text changes. Everything in the booth is tagged myst.here.
scoreboard players operation .slot myst = @s myst.booth_slot
execute as @e[tag=myst.booth_label,tag=myst.here] if score @s myst.booth_slot = .slot myst run tag @s add myst.drawing

data modify storage myst:booth label set value {text:"",color:"white",extra:[]}
execute if entity @s[tag=myst.picked] run data modify storage myst:booth label.color set value "green"
execute if entity @s[tag=myst.aimed] run data modify storage myst:booth label.extra append value "> "
execute if entity @s[tag=myst.choice,tag=!myst.picked] run data modify storage myst:booth label.extra append value "[  ]"
execute if entity @s[tag=myst.choice,tag=myst.picked] run data modify storage myst:booth label.extra append value "[✔]"
execute if entity @s[tag=myst.choice,tag=myst.aimed] run data modify storage myst:booth label.extra append value " <"
# The name goes under its checkbox, so long names don't run into each other.
execute if entity @s[tag=myst.choice] run data modify storage myst:booth label.extra append value "\n"
data modify storage myst:booth label.extra append from entity @s data.name
execute if entity @s[tag=!myst.choice,tag=myst.aimed] run data modify storage myst:booth label.extra append value " <"
data modify entity @e[tag=myst.drawing,limit=1] text set from storage myst:booth label

# Text backgrounds are colors with transparency, as one number: see-through black, or solid blue while aimed at.
data modify entity @e[tag=myst.drawing,limit=1] background set value 1073741824
execute if entity @s[tag=myst.aimed] run data modify entity @e[tag=myst.drawing,limit=1] background set value -14655296
tag @e[tag=myst.drawing] remove myst.drawing
