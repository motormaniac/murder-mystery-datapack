# Called as each player in the game when a new round starts, before the seekers are picked.
function freeze:hider/release
scoreboard players operation @s freeze.session = .session freeze.global
scoreboard players set @s freeze.safe_until 0
team join freeze.hider @s
