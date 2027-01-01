# Called when a player leaves a booth. Takes their ID, and looks up where they came from.
$data modify storage myst:booth go set from storage myst:booth return.$(id)
$data remove storage myst:booth return.$(id)
