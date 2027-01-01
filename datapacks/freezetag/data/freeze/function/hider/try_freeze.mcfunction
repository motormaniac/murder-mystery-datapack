# Called as and at a hider who was tapped by a seeker, tagged freeze.tapper. Hiders who were just unfrozen are safe.
execute store result score .now freeze run time query gametime
execute if score @s freeze.safe_until > .now freeze run return run title @a[tag=freeze.tapper] actionbar [{selector:"@s"}," was just unfrozen, so they're safe"]

tag @s add freeze.frozen
function freeze:hider/hold
title @s actionbar ["You were frozen by ",{selector:"@e[tag=freeze.tapper]"}]
title @a[tag=freeze.tapper] actionbar ["You froze ",{selector:"@s"}]
playsound minecraft:block.glass.break player @a ~ ~ ~
