# Called as each player in the booth test, for each question.
tag @s add myst.asking
execute if score @s myst.test_step matches 1 run tag @e[tag=myst.npc] add myst.option
execute if score @s myst.test_step matches 2 run tag @e[tag=myst.character,tag=!myst.asking] add myst.option
execute if score @s myst.test_step matches 3 run tag @e[tag=myst.character] add myst.option
tag @s remove myst.asking
execute if score @s myst.test_step matches 1 run return run function myst:booth/ask {question:1,picks:1,skip:"random",title:"Who gets your trust?"}
execute if score @s myst.test_step matches 2 run return run function myst:booth/ask {question:2,picks:3,skip:"random",title:"Cleric: are any of these three evil?"}
execute if score @s myst.test_step matches 3 run function myst:booth/ask {question:3,picks:1,skip:"none",title:"Who should be banished?"}
