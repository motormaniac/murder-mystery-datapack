# Called when a character's icon is being made. Takes the position of its color in the list.
$data modify storage myst:menu icon.color set from storage myst:menu colors[$(index)]
