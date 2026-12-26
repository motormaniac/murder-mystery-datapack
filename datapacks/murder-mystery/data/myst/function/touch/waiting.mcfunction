# a touched b, and b hasn't touched back yet
$title @a[scores={myst.id=$(a)}] actionbar ["You reached out to ",{"selector":"@e[scores={myst.id=$(b)}]"}]
$title @a[scores={myst.id=$(b)}] actionbar [{"selector":"@e[scores={myst.id=$(a)}]"}," touched you"]
$execute as @e[type=mannequin,tag=myst.npc,scores={myst.id=$(b)}] run function myst:npc/queue_reply
