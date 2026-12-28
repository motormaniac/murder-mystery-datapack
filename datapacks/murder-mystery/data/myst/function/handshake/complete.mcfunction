# Called as a player whose tap was just returned. They are tagged myst.tapped and the other player is tagged myst.tapper.
# Takes both of their IDs. Anything that happens on a handshake goes here.
$scoreboard players reset .$(tapper)_$(tapped) myst.tap_expires
$scoreboard players reset .$(tapped)_$(tapper) myst.tap_expires

execute store result score .ready myst run time query gametime
scoreboard players operation .ready myst += #handshake_cooldown myst.global
scoreboard players operation @a[tag=myst.tapper] myst.shake_ready = .ready myst
scoreboard players operation @a[tag=myst.tapped] myst.shake_ready = .ready myst

title @a[tag=myst.tapper] actionbar ["You shook hands with ",{selector:"@a[tag=myst.tapped]"}]
title @a[tag=myst.tapped] actionbar ["You shook hands with ",{selector:"@a[tag=myst.tapper]"}]
