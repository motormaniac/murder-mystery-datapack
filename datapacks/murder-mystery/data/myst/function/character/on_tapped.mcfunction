# Called as a character that was just tapped and hasn't tapped back. The other character is tagged myst.tapper.
title @s actionbar [{selector:"@e[tag=myst.tapper]"}," tapped you"]
execute if entity @s[tag=myst.npc] run function myst:npc/queue_reply
