# Called as each of the two characters in a handshake. The other character is tagged myst.partner.
title @s actionbar ["You shook hands with ",{selector:"@e[tag=myst.partner]"}]
function myst:character/hold_message
