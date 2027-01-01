# Called to check that loads and shuffles cover everything they should.
scoreboard players set .tries btest 400
scoreboard players set .bad btest 0
scoreboard players set .low btest 99
scoreboard players set .high btest 0
scoreboard players set .live_first btest 0
function btest:random_load
execute store success score .ok btest if score .bad btest matches 0 if score .low btest matches 2 if score .high btest matches 8
function btest:pass_if {name:"400 loads all have both kinds, and range from 2 to 8 shells"}
# Live and blank are equally likely overall, so about 200.
execute store success score .ok btest if score .live_first btest matches 140..260
function btest:pass_if {name:"the first shell is live about half the time"}
