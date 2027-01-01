# Called after the table is built.
execute store result score .n btest if entity @e[tag=buckshot.sit_box]
execute store success score .ok btest positioned 0.5 100 0.5 if entity @e[tag=buckshot.table,distance=..0.1] if score .n btest matches 4
function btest:pass_if {name:"the table has 4 open seats"}
