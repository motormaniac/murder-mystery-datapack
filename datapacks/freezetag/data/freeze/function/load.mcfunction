# Called by the server when the datapack loads.
scoreboard objectives add freeze dummy
scoreboard objectives add freeze.global dummy

# Game time when an unfrozen hider can be frozen again.
scoreboard objectives add freeze.safe_until dummy
# Which round a player or placed block is from. Players who were offline when that round ended are cleaned up when they return.
scoreboard objectives add freeze.session dummy

team add freeze.seeker "Seekers"
team modify freeze.seeker color red
team add freeze.hider "Hiders"
team modify freeze.hider color aqua

# Ticks until a placed block breaks. Held by the marker in it.
scoreboard objectives add freeze.breaks_in dummy

# State, kept when reloading
## 1 while a game is running
scoreboard players add .running freeze.global 0
## Goes up each time a game stops or a new round starts
scoreboard players add .session freeze.global 0
## Ticks until the next round, or 0 while a round is being played
scoreboard players add .reset_in freeze.global 0
## Ticks until everyone gets a powerup
scoreboard players add .next_powerup freeze.global 0

# Constants
## How long a hider can't be frozen after being unfrozen (in ticks)
scoreboard players set .safe_time freeze.global 40
## How long after the seekers win the next round starts (in ticks)
scoreboard players set .win_delay freeze.global 100
## How often everyone gets a random powerup (in ticks)
scoreboard players set .powerup_gap freeze.global 100
## How long after spawning a creeper explodes (in ticks)
scoreboard players set .creeper_fuse freeze.global 10
## How long placed blocks last (in ticks)
scoreboard players set .block_time freeze.global 600
## How long before breaking they turn yellow, then red (in ticks)
scoreboard players set .block_yellow freeze.global 200
scoreboard players set .block_red freeze.global 100
