# Called to choose for a character who skipped, or for an NPC. Takes how many to pick, at least 1.
# Picks from everything tagged myst.option, and tags the picks myst.chosen.
$tag @e[tag=myst.option,sort=random,limit=$(picks)] add myst.chosen
