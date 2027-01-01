# Called by the server at the start of a new round, when everyone is a hider. Takes how many seekers to pick.
# Nobody is a seeker twice in a row, unless there's nobody else.
$team join freeze.seeker @e[tag=freeze.player,tag=!freeze.was_seeker,sort=random,limit=$(seekers)]
execute unless entity @e[tag=freeze.player,team=freeze.seeker] run team join freeze.seeker @e[tag=freeze.player,sort=random,limit=1]
