# Called as and at each NPC in the walking test, every tick.
# Stand still while waiting to tap someone back.
execute if score @s myst.reply_at matches 0.. run return 0

execute if score @s myst.walk_to matches 1.. run return run function myst:test/walk/walk
execute if score @s myst.walk_next <= .now myst run return run function myst:test/walk/start_trip

# Players can't push it while it waits. An immovable NPC doesn't fall, so let it land first.
execute if data entity @s {immovable:0b,OnGround:1b} run data modify entity @s immovable set value 1b
