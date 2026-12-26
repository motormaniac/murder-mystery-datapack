# Forget every touch and handshake
data remove storage myst:round touch
data remove storage myst:round shake
scoreboard players set @e[scores={myst.id=1..}] myst.shakes 0
scoreboard players set @e[type=mannequin,tag=myst.npc] myst.reply -1
