# Called to fill player 1's booth with 15 choices, which fills the grid.
tag @e[tag=myst.character] add myst.option
scoreboard players operation @e[tag=mtest.p1] myst.chooser = @e[tag=mtest.a,limit=1] myst.id
execute as @e[tag=mtest.p1] run function myst:booth/ask {question:5,picks:3,skip:"random",title:"All"}
