# Called when an NPC is about to spawn. Takes the position of its name in the list.
$data modify storage myst:npc spawn.name set from storage myst:npc names[$(index)]
