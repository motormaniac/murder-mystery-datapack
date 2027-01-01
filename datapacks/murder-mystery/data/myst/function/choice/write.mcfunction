# Called for each pick when a choice is saved. Takes the question number and both characters' IDs.
$scoreboard players operation .$(question)_$(chooser)_$(choice) myst.picked_on = .round myst.global
