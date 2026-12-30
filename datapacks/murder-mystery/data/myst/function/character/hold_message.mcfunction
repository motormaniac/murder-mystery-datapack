# Called as a character that was just sent an actionbar message, so their slot display doesn't replace it right away.
execute store result score @s myst.message_until run time query gametime
scoreboard players operation @s myst.message_until += .message_time myst.global
