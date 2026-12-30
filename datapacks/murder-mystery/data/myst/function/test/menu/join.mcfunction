# Called as and at each player when the menu test starts.
scoreboard players set @s myst.picks 0
scoreboard players set @s myst.pick 0
scoreboard players set @s myst.menu 0
tag @s add myst.choosing
tellraw @s {text:"[Click here to open the menu again if you close it]",color:"aqua",click_event:{action:"run_command",command:"trigger myst.menu"}}
function myst:test/menu/open
