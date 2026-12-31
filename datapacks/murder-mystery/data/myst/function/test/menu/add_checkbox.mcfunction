# Called as a character being added to a checkbox menu. Takes the checkbox's number and the ID of the player choosing.
$data modify storage myst:menu option set value {type:"minecraft:boolean",key:"box$(number)",on_true:"1",on_false:"0"}
data modify storage myst:menu option.label set from storage myst:menu name
$scoreboard players operation .$(player)_$(number) myst.option = @s myst.id
