# Called to forget a character's earlier picks. Takes the question number and the ID of the character who chose.
$data modify storage myst:choice pick set value {question:$(question),chooser:$(chooser)}
execute as @e[tag=myst.character] run function myst:choice/clear_one
