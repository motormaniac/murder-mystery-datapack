# Called to skip ahead. Takes how many ticks placed blocks should have left.
$scoreboard players set @e[type=marker,tag=freeze.block] freeze.breaks_in $(ticks)
