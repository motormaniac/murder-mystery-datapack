# Called as each character, to check whether a player in the booth test picked it. Takes the question number and both IDs.
$execute if score .$(question)_$(chooser)_$(choice) myst.picked_on = .round myst.global run tellraw @a[tag=myst.asking] ["- ",{selector:"@s"}]
