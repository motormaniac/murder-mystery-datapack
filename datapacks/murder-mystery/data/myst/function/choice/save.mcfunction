# Called when a character's choice is final, for players and NPCs. Each pick is tagged myst.chosen, and can be anything with that character's myst.id.
# Takes the question number, the ID of the character choosing, and how many picks there must be. Saves nothing if the number is wrong.
# A pick counts for this round if .{question}_{chooser}_{choice} in myst.picked_on is the current round.
$function myst:choice/clear {question:$(question),chooser:$(chooser)}
execute store result score .chosen myst if entity @e[tag=myst.chosen]
$execute if score .chosen myst matches $(picks) as @e[tag=myst.chosen] run function myst:choice/save_one
tag @e remove myst.chosen
