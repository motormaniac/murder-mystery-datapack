# Called by an admin who wants to test hotbar slot abilities on every player.
# Replaces whatever is in slots 1 to 4.
function myst:test/slots/stop
execute as @a run function myst:test/slots/join
