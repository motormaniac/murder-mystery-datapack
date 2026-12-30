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
scoreboard players set .handshake_window myst.global 60
## How long a player has to wait before they can shake hands again (in ticks)
scoreboard players set .handshake_cooldown myst.global 200
## The shortest and longest an NPC waits before tapping back (in ticks). The longest must be higher.
scoreboard players set .npc_reply_min myst.global 8
scoreboard players set .npc_reply_max myst.global 20
## How far away an NPC can tap someone back (in blocks)
scoreboard players set .npc_reach myst.global 4
## How high names float above a character's feet in the outfit test (in tenths of a block)
scoreboard players set .name_height myst.global 21
