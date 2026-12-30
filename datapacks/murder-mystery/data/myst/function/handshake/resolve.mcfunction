# Called when one character taps another. They are tagged myst.tapper and myst.tapped.
# Takes both of their IDs, and decides whether the tap is a handshake, a new tap, or not allowed.

# The .{tapper}_{tapped} score tracks when that character's tap on the other expires.

execute store result score .now myst run time query gametime

# Tapping back is allowed even on cooldown, so check it first.
$execute if score .$(tapped)_$(tapper) myst.tap_expires >= .now myst run return run function myst:handshake/complete {tapper:$(tapper),tapped:$(tapped)}
execute if score @e[tag=myst.tapper,limit=1] myst.shake_ready > .now myst run return run function myst:handshake/on_cooldown

$scoreboard players operation .$(tapper)_$(tapped) myst.tap_expires = .now myst
$scoreboard players operation .$(tapper)_$(tapped) myst.tap_expires += .handshake_window myst.global
title @a[tag=myst.tapper] actionbar ["You tapped ",{selector:"@e[tag=myst.tapped]"}]
execute as @a[tag=myst.tapper] run function myst:character/hold_message
execute as @e[tag=myst.tapped] run function myst:character/on_tapped
execute as @e[tag=myst.tapper] run function myst:character/on_tap
