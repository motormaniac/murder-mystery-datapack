# Called as each character, to look up whether it was picked.
execute store result storage mtest:t choice int 1 run scoreboard players get @s myst.id
function mtest:booth/count_look with storage mtest:t
