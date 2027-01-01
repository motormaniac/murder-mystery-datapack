# Called as each player that was just hit. The player who punched one of them is tagged freeze.tapper.
# Several players can be hit in the same tick, so only continue if that player hit this one.
scoreboard players set .is_target freeze 0
execute on attacker if entity @s[tag=freeze.tapper] run scoreboard players set .is_target freeze 1
execute if score .is_target freeze matches 1 at @s run function freeze:tap/resolve
