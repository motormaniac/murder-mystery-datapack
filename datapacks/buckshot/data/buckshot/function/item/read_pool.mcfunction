# Called when dealing an item. Takes its position in the list of allowed items.
$execute store result score .type buckshot run data get storage buckshot:item pool[$(index)]
