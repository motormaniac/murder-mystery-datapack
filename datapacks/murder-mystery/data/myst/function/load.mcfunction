# Called by the server when the datapack loads.
scoreboard objectives add myst dummy
scoreboard objectives add myst.global dummy

# Unique number for each character. Never reset.
scoreboard objectives add myst.id dummy
# Game time when a character's handshake cooldown ends.
scoreboard objectives add myst.shake_ready dummy
# Game time when a tap expires. Held by fake players named ".{tapper id}_{tapped id}".
scoreboard objectives add myst.tap_expires dummy
# Game time when an NPC will tap back everyone who tapped it. Only set while it's waiting to.
scoreboard objectives add myst.reply_at dummy

# Settings
## How long a player has to reciprocate a handshake (in ticks)
scoreboard players set #handshake_window myst.global 60
## How long a player has to wait before they can shake hands again (in ticks)
scoreboard players set #handshake_cooldown myst.global 200
