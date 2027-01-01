# Called by the server when the datapack loads.
scoreboard objectives add freeze dummy
scoreboard objectives add freeze.global dummy

# Game time when an unfrozen hider can be frozen again.
scoreboard objectives add freeze.safe_until dummy
# Which game a player joined. Players who were offline when that game ended are cleaned up when they return.
scoreboard objectives add freeze.session dummy

team add freeze.seeker "Seekers"
team modify freeze.seeker color red
team add freeze.hider "Hiders"
team modify freeze.hider color aqua

# State, kept when reloading
## 1 while a game is running
scoreboard players add .running freeze.global 0
## Goes up each time a game stops
scoreboard players add .session freeze.global 0

# Constants
## How long a hider can't be frozen after being unfrozen (in ticks)
scoreboard players set .safe_time freeze.global 40
