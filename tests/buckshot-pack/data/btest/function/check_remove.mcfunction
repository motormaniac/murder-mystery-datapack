# Called at the end to remove the table.
function buckshot:remove
execute store success score .ok btest unless entity @e[tag=buckshot.part] unless entity @e[tag=buckshot.player]
function btest:pass_if {name:"removing the table leaves nothing behind"}
