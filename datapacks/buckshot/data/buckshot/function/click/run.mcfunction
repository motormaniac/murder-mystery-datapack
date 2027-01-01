# Called when a button's click counts, with what it does in .action and .target buckshot.
execute if score .action buckshot matches 3 run return run function buckshot:game/start
# Everything else is only for the player whose turn it is.
execute unless score .playing buckshot.game matches 1 run return 0
execute unless score .wait buckshot.game matches 0 run return 0
execute if score .action buckshot matches 1 run return run function buckshot:shot/aim
execute if score .action buckshot matches 2 run return run function buckshot:item/skip_target
execute if score .action buckshot matches 4 run return run function buckshot:item/click
execute if score .action buckshot matches 5 run return run function buckshot:item/steal
