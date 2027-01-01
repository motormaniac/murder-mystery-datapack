# Called as each living seat before every load. Deals the round's number of items, until its 8 slots are full.
scoreboard players operation .deal_left buckshot = .items buckshot.game
execute if score .deal_left buckshot matches 1.. run function buckshot:item/deal_one
