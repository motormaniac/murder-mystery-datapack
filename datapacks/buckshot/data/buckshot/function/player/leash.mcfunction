# Called as a player, at their seat. Takes how far they can move. Keeps the direction they're looking.
$execute unless entity @s[distance=..$(blocks)] run tp @s ~ ~ ~
