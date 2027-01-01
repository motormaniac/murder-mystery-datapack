# Called after a new round starts. Takes how many seekers and hiders there should be, and what is being checked.
# The last round's seekers are tagged ftest.old.
execute store result score .n ftest if entity @e[tag=ftest.player,team=freeze.seeker]
execute store result score .hiders ftest if entity @e[tag=ftest.player,team=freeze.hider]
$execute if score .n ftest matches $(seekers) if score .hiders ftest matches $(hiders) if score .reset_in freeze.global matches 0 unless entity @e[tag=ftest.old,team=freeze.seeker] unless entity @e[tag=freeze.frozen] unless entity @e[tag=ftest.player,predicate=freeze:held] run scoreboard players set .ok ftest 1
$function ftest:pass_if {name:"$(name)"}
execute unless entity @e[tag=ftest.player,team=freeze.seeker,predicate=!freeze:invisible] unless entity @e[tag=ftest.player,team=freeze.hider,predicate=freeze:invisible] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"invisibility moves to the new seekers"}
