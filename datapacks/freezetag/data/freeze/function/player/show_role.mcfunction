# Called as a player when they join the game, and when a new round starts.
execute if entity @s[team=freeze.seeker] run title @s actionbar "You're a seeker. Tap hiders to freeze them!"
execute if entity @s[team=freeze.hider] run title @s actionbar "You're a hider. Tap frozen hiders to unfreeze them!"
