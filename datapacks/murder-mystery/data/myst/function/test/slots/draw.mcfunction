# Called as a player in the slot test, every tick unless a message is showing. How long they've been on this slot is in .held myst.
data modify storage myst:slots text set value {knife:{text:"1 Knife",color:"gray"},hands:{text:"2 Hands",color:"gray"},poison:{text:"3 Poison Tap",color:"gray"},mimic:{text:"4 Mimic",color:"gray"}}

execute if score @s myst.slot matches 0 run data modify storage myst:slots text.knife set value {text:"[1 Knife]",color:"white"}
execute if score @s myst.slot matches 1 run data modify storage myst:slots text.hands set value {text:"[2 Hands]",color:"white"}
execute if score @s myst.slot matches 2 run data modify storage myst:slots text.poison set value {text:"[3 Poison Tap]",color:"yellow"}
execute if entity @s[tag=myst.armed] run data modify storage myst:slots text.poison set value {text:"[3 Poison Tap READY]",color:"green"}

# Show how close Mimic is to being used.
scoreboard players set .hundred myst 100
scoreboard players operation .percent myst = .held myst
scoreboard players operation .percent myst *= .hundred myst
scoreboard players operation .percent myst /= .hold_time myst.global
execute if score @s myst.slot matches 3 run data modify storage myst:slots text.mimic set value [{text:"[4 Mimic ",color:"yellow"},{score:{name:".percent",objective:"myst"}},"%]"]

# These replace the text above.
execute if score @s myst.slot matches 2 if entity @s[tag=myst.slot_spent] run data modify storage myst:slots text.poison set value {text:"[3 Poison Tap: switch slots to use]",color:"red"}
execute if score @s myst.slot matches 3 if entity @s[tag=myst.slot_spent] run data modify storage myst:slots text.mimic set value {text:"[4 Mimic: switch slots to use]",color:"red"}
execute if score @s myst.poison_ready > .now myst run data modify storage myst:slots text.poison set value {text:"3 Poison Tap (used)",color:"dark_gray"}
execute if score @s myst.mimic_ready > .now myst run data modify storage myst:slots text.mimic set value {text:"4 Mimic (used)",color:"dark_gray"}

function myst:test/slots/show with storage myst:slots text
