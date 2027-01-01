# Called to count a fake player's saved picks for a question. Takes the player's tag and the question.
scoreboard players set .n mtest 0
execute as @e[tag=myst.character] run function mtest:booth/count_ids
$data modify storage mtest:t q set value $(question)
$execute store result storage mtest:t chooser int 1 run scoreboard players get @e[tag=$(tag),limit=1] myst.id
execute as @e[tag=myst.character] run function mtest:booth/count_one
