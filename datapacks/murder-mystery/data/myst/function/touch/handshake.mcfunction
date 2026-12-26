# a and b touched each other. Each pair counts once per round.
$data remove storage myst:round touch."$(a)_$(b)"
$data remove storage myst:round touch."$(b)_$(a)"
$execute unless data storage myst:round shake."$(lo)_$(hi)" run scoreboard players add @e[scores={myst.id=$(a)}] myst.shakes 1
$execute unless data storage myst:round shake."$(lo)_$(hi)" run scoreboard players add @e[scores={myst.id=$(b)}] myst.shakes 1
$data modify storage myst:round shake."$(lo)_$(hi)" set value 1b
$title @a[scores={myst.id=$(a)}] actionbar ["You shook hands with ",{"selector":"@e[scores={myst.id=$(b)}]"}]
$title @a[scores={myst.id=$(b)}] actionbar ["You shook hands with ",{"selector":"@e[scores={myst.id=$(a)}]"}]
