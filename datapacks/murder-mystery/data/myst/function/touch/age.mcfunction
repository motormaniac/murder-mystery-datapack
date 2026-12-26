# Turn the time of the other touch into how many ticks ago it was
scoreboard players operation #then myst.var = #age myst.var
scoreboard players operation #age myst.var = #now myst.var
scoreboard players operation #age myst.var -= #then myst.var
