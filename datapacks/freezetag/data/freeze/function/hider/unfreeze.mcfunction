# Called as and at a frozen hider who was tapped by another hider, tagged freeze.tapper.
function freeze:hider/release
execute store result score @s freeze.safe_until run time query gametime
scoreboard players operation @s freeze.safe_until += .safe_time freeze.global
title @s actionbar ["You were unfrozen by ",{selector:"@e[tag=freeze.tapper]"},". You're safe for a moment!"]
title @a[tag=freeze.tapper] actionbar ["You unfroze ",{selector:"@s"}]
playsound minecraft:entity.player.levelup player @a ~ ~ ~
