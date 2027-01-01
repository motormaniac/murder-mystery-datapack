# Called as a player in a booth, where they should be standing. Takes how far they can move, in blocks.
$execute unless entity @s[distance=..$(blocks)] run tp @s ~ ~ ~
