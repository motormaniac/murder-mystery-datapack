# Called as an NPC that is choosing when to tap back. Takes the shortest and longest delay, in ticks.
$execute store result score .delay myst run random value $(min)..$(max)
