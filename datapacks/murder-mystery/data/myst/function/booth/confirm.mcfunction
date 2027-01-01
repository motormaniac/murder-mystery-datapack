# Called as a player who clicked Confirm. Only works with exactly the right number of picks.
execute store result score .picked myst if entity @e[tag=myst.choice,tag=myst.picked,tag=myst.here]
execute if score .picked myst = @s myst.picks_needed run return run function myst:booth/submit

title @s actionbar [{text:"Tick exactly ",color:"red"},{score:{name:"@s",objective:"myst.picks_needed"}},". You've ticked ",{score:{name:".picked",objective:"myst"}},"."]
function myst:character/hold_message
execute at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.7
