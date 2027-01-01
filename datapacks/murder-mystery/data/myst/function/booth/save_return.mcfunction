# Called when a player enters a booth. Takes their ID, and saves where they came from.
$data modify storage myst:booth return.$(id) set from storage myst:booth go
