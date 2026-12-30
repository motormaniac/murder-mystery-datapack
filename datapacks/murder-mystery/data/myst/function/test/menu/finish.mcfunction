# Called as a player who has made every pick, skipped, or has no names left.
tag @s remove myst.choosing
tellraw @s ["Finished with ",{score:{name:"@s",objective:"myst.picks"}}," picks"]
