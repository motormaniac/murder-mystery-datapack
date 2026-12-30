# Called as a character whose tap was allowed, including a tap back. The other character is tagged myst.tapped.
execute if entity @s[tag=myst.armed] run function myst:test/slots/use_tap
