# Called when a tap is returned. The character tapping back is tagged myst.tapper and the other is tagged myst.tapped.
# Takes both of their IDs. Anything that happens to each character on a handshake goes in their on_handshake function.
$scoreboard players reset .$(tapper)_$(tapped) myst.tap_expires
$scoreboard players reset .$(tapped)_$(tapper) myst.tap_expires

execute store result score .ready myst run time query gametime
scoreboard players operation .ready myst += .handshake_cooldown myst.global
scoreboard players operation @e[tag=myst.tapper] myst.shake_ready = .ready myst
scoreboard players operation @e[tag=myst.tapped] myst.shake_ready = .ready myst

execute as @e[tag=myst.tapper] run function myst:character/on_tap

tag @e[tag=myst.tapped] add myst.partner
execute as @e[tag=myst.tapper] run function myst:character/on_handshake
tag @e remove myst.partner
tag @e[tag=myst.tapper] add myst.partner
execute as @e[tag=myst.tapped] run function myst:character/on_handshake
tag @e remove myst.partner
