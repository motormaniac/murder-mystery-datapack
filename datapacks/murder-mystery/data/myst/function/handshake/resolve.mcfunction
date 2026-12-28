# Called as a player who was just punched. They are tagged myst.tapped and the puncher is tagged myst.tapper.
# Takes both of their IDs, and decides whether the punch is a handshake, a new tap, or not allowed.

# The .{tapper}_{tapped} score tracks when that player's tap on the other expires.

execute store result score .now myst run time query gametime

# Tapping back is allowed even on cooldown, so check it first.
$execute if score .$(tapped)_$(tapper) myst.tap_expires >= .now myst run return run function myst:handshake/complete {tapper:$(tapper),tapped:$(tapped)}
execute if score @a[tag=myst.tapper,limit=1] myst.shake_ready > .now myst run return run function myst:handshake/on_cooldown

$scoreboard players operation .$(tapper)_$(tapped) myst.tap_expires = .now myst
$scoreboard players operation .$(tapper)_$(tapped) myst.tap_expires += #handshake_window myst.global
title @a[tag=myst.tapper] actionbar ["You tapped ",{selector:"@a[tag=myst.tapped]"}]
title @a[tag=myst.tapped] actionbar [{selector:"@a[tag=myst.tapper]"}," tapped you"]
