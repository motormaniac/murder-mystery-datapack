# Called to make the current seekers win. Remembers who they were.
tag @e remove ftest.old
tag @e[tag=ftest.player,team=freeze.seeker] add ftest.old
tag @e[tag=ftest.player,team=freeze.hider] add freeze.frozen
