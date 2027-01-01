# Called as and at the current player's seat, to choose who skips a turn.
tag @s add buckshot.viewer
function buckshot:turn/draw_targets {verb:"Skip ",action:2,color:"aqua"}
tag @s remove buckshot.viewer
