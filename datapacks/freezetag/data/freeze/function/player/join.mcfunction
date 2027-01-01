# Called as a player who isn't in the running game yet. Anyone who isn't a seeker becomes a hider.
tag @s add freeze.player
scoreboard players operation @s freeze.session = .session freeze.global
scoreboard players set @s freeze.safe_until 0
execute unless entity @s[team=freeze.seeker] run team join freeze.hider @s
execute if entity @s[team=freeze.seeker] run title @s actionbar "You're a seeker. Tap hiders to freeze them!"
execute if entity @s[team=freeze.hider] run title @s actionbar "You're a hider. Tap frozen hiders to unfreeze them!"
