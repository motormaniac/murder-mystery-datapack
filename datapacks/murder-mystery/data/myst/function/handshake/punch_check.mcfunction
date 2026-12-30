# Called as each character that was just hit. The player who punched one of them is tagged myst.tapper.
# Several characters can be hit in the same tick, so only continue if that player hit this one.
scoreboard players set .is_target myst 0
execute on attacker if entity @s[tag=myst.tapper] run scoreboard players set .is_target myst 1
execute if score .is_target myst matches 0 run return 0

tag @s add myst.tapped
# A knife hit is never a tap.
execute as @a[tag=myst.tapper] if items entity @s weapon.mainhand *[custom_data~{myst:{knife:1b}}] at @s run return run function myst:test/slots/knife_hit
function myst:handshake/tap
