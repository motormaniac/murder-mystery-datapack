# Called as an NPC that was just tapped. Picks when it will tap back, unless it's already about to.
execute if score @s myst.reply_at matches 0.. run return 0
execute store result score @s myst.reply_at run time query gametime
execute store result score .delay myst run random value 8..20
scoreboard players operation @s myst.reply_at += .delay myst
