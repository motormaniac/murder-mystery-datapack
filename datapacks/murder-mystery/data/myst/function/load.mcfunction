# Character ID, shared by players and NPCs. Never reset, so IDs stay unique.
scoreboard objectives add myst.id dummy
# Unique handshakes this round
scoreboard objectives add myst.shakes dummy
# NPC: ticks until it returns a touch (-1 = idle), and the ID it will touch
scoreboard objectives add myst.reply dummy
scoreboard objectives add myst.reply_to dummy
scoreboard objectives add myst.var dummy

# Setting: how many ticks two touches can be apart and still count as a handshake
scoreboard players set #window myst.var 60
scoreboard players set #20 myst.var 20
