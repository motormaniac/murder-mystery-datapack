# Called after enough clicks to finish a game.
execute store result score .n btest run scoreboard players get .clicks btest
tellraw @a {score:{name:".clicks",objective:"btest"}}
execute store success score .ok btest if score .playing buckshot.game matches 0 if score .n btest matches 10.. if score .round buckshot.game matches 3..
function btest:pass_if {name:"random clicks can play a whole game to the end"}
execute store success score .ok btest unless entity @e[tag=buckshot.item] unless entity @e[tag=buckshot.shell] if entity @e[tag=buckshot.box,scores={buckshot.action=3}]
function btest:pass_if {name:"after a game the table is clear, and everyone can start again"}
