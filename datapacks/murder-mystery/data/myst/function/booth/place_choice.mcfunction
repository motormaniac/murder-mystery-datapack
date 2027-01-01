# Called as each character that can be chosen, where the player stands in their booth. Takes where its copy goes and how high its name floats.
$execute positioned ~$(x) ~$(y) ~$(z) run function myst:booth/summon_choice {label:$(label)}
