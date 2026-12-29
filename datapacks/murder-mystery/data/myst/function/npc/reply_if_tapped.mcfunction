# Called as a character near an NPC that is tapping back. The NPC is tagged myst.replier.
# Takes both of their IDs. The NPC only taps the character if their tap on it hasn't expired.
execute store result score .now myst run time query gametime
$execute unless score .$(tapper)_$(npc) myst.tap_expires >= .now myst run return 0

tag @s add myst.tapped
tag @e[tag=myst.replier] add myst.tapper
execute as @e[tag=myst.replier] run swing @s mainhand
function myst:handshake/tap
