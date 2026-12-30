# Called when a character tagged myst.tapper starts a tap during their handshake cooldown.
title @a[tag=myst.tapper] actionbar "You can't start another handshake yet"
execute as @a[tag=myst.tapper] run function myst:character/hold_message
