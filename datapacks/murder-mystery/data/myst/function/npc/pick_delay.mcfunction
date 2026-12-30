# Called as an NPC that needs a random delay or amount. Takes the lowest and highest value.
$execute store result score .delay myst run random value $(min)..$(max)
