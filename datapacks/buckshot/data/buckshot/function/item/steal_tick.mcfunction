# Called every tick while the current player chooses what to steal. The Adrenaline is wasted if they take too long.
scoreboard players remove .stealing buckshot.game 1
execute if score .stealing buckshot.game matches 1.. run return 0
function buckshot:panel/clear
tellraw @a[tag=buckshot.player] {text:"The Adrenaline wears off",color:"gray"}
function buckshot:turn/continue
