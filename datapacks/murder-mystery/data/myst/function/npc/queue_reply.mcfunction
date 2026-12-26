# Return character #a's touch after a short, human-looking delay
scoreboard players operation @s myst.reply_to = #a myst.var
execute store result score @s myst.reply run random value 8..20
