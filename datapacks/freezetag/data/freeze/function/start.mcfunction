# Called by an operator to start a game with everyone online.
# To choose the seekers, run "/team join freeze.seeker <player>" first. Otherwise one is picked at random.
execute if score .running freeze.global matches 1 run return run tellraw @s "Freeze tag is already running"
execute unless entity @e[team=freeze.seeker] run team join freeze.seeker @r
scoreboard players set .running freeze.global 1
function freeze:powerup/reset
tellraw @a ["Freeze tag has started! Seekers: ",{selector:"@e[team=freeze.seeker]"}]
