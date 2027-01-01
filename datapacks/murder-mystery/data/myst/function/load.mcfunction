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

# Game time when a player's last actionbar message can be replaced by their slot display.
scoreboard objectives add myst.message_until dummy

# Choices
## The round a pick was made in. Held by fake players named ".{question}_{chooser id}_{choice id}".
scoreboard objectives add myst.picked_on dummy
## The current round. Starts at 0 in a new world, and is never reset by reloading.
scoreboard players add .round myst.global 0

# Booths
## Which booth a player, or something in a booth, belongs to.
scoreboard objectives add myst.booth dummy
## Which time the booths were open when a player entered. It goes up when they close, so players who were offline can be moved out.
scoreboard objectives add myst.booth_session dummy
scoreboard players add #booth_session myst 0
## Game time when a player runs out of time, and when their next click counts.
scoreboard objectives add myst.booth_end dummy
scoreboard objectives add myst.click_ready dummy
## The question a player is answering, how many picks it needs, and 1 if skipping it picks at random.
scoreboard objectives add myst.question dummy
scoreboard objectives add myst.picks_needed dummy
scoreboard objectives add myst.skip_random dummy
## ID of the character a player is choosing for.
scoreboard objectives add myst.chooser dummy
## Connects each choice or button to its text.
scoreboard objectives add myst.booth_slot dummy
## Which question a player is on in the booth test.
scoreboard objectives add myst.test_step dummy

# Slot test
## Selected hotbar slot, from 0 to 8, and the game time when they moved to it.
scoreboard objectives add myst.slot dummy
scoreboard objectives add myst.slot_since dummy
## Game time when each test ability can be used again.
scoreboard objectives add myst.poison_ready dummy
scoreboard objectives add myst.mimic_ready dummy

# Walking test
## A waypoint's number, and the number of the waypoint it was connected to when placed.
scoreboard objectives add myst.waypoint dummy
scoreboard objectives add myst.waypoint_parent dummy
## The waypoint an NPC was last at, the one it's walking to, and the one it came from.
scoreboard objectives add myst.walk_at dummy
scoreboard objectives add myst.walk_to dummy
scoreboard objectives add myst.walk_from dummy
## How many more waypoints an NPC visits on this trip, and the game time when its next trip starts.
scoreboard objectives add myst.walk_hops dummy
scoreboard objectives add myst.walk_next dummy
## The closest an NPC has been to the waypoint it's walking to, and the game time when it last got closer.
scoreboard objectives add myst.walk_closest dummy
scoreboard objectives add myst.walk_progress dummy

# Menu test
## A menu answer: a character's ID, or -1 to skip. Triggers can be used without admin permissions.
scoreboard objectives add myst.pick trigger
## Used to open a closed menu again.
scoreboard objectives add myst.menu trigger
## How many names a player has picked so far.
scoreboard objectives add myst.picks dummy
## 1 if a player has picked a character. Held by fake players named ".{player id}_{character id}".
scoreboard objectives add myst.picked dummy
## How many characters were in a player's last menu.
scoreboard objectives add myst.options dummy
## Which character each checkbox stood for. Held by fake players named ".{player id}_{checkbox number}".
scoreboard objectives add myst.option dummy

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
## How long handshake messages stay up before the slot display comes back (in ticks)
scoreboard players set .message_time myst.global 30
## How long a player stays on a slot before a tap ability arms (in ticks)
scoreboard players set .arm_time myst.global 10
## How long a player stays on a slot to use an ability that has no tap (in ticks)
scoreboard players set .hold_time myst.global 30
## How long before a used ability comes back in the slot test (in ticks)
scoreboard players set .test_ability_reset myst.global 100
## How fast NPCs move (in hundredths of a block per tick). Players walk at about 22 and sprint at about 28.
scoreboard players set .npc_speed myst.global 28
## How likely a moving NPC on the ground is to jump each tick (in percent). 0 never jumps, 100 always does. Only used with Motion.
scoreboard players set .npc_jump_chance myst.global 4
## How hard NPCs jump (in hundredths of a block per tick). Players jump at 42.
scoreboard players set .npc_jump_power myst.global 42
## How long an NPC can be blocked before it tries jumping (in ticks)
scoreboard players set .npc_blocked_jump myst.global 4
## How NPCs move in the walking test: 1 pushes them with Motion, 0 teleports them. Changes on their next trip.
scoreboard players set .npc_use_motion myst.global 1
## How long an NPC can be blocked before it teleports to its waypoint (in ticks). Only used with Motion.
scoreboard players set .npc_stuck_time myst.global 40
## The shortest and longest an NPC waits between trips (in ticks). The longest must be higher.
scoreboard players set .npc_wait_min myst.global 40
scoreboard players set .npc_wait_max myst.global 120
## The most waypoints an NPC visits in one trip. Must be at least 2.
scoreboard players set .npc_max_hops myst.global 2
## How close a click must be to select or delete something with the walking test's spawn eggs (in blocks)
scoreboard players set .egg_reach myst.global 3
## How many names each player picks in the menu test
scoreboard players set .test_picks myst.global 3
## Which menu layout the test uses: 1 list, 2 grid, 3 dropdown, 4 checkboxes
scoreboard players set .menu_layout myst.global 1
## How many columns the grid menu has. Bedrock ignores this.
scoreboard players set .menu_columns myst.global 3
## How many booths to build, and the distance between them (in blocks). Booths are 17 blocks wide. Only used when building.
scoreboard players set .booth_count myst.global 8
scoreboard players set .booth_spacing myst.global 40
## How long a player has in a booth, for all of their questions together (in ticks)
scoreboard players set .booth_time myst.global 600
## How many choices fit in a row, and the distance between them (in tenths of a block).
scoreboard players set .booth_columns myst.global 5
scoreboard players set .booth_column_gap myst.global 13
## How far away the first row is, and how high its feet are compared to the player's (in tenths of a block)
scoreboard players set .booth_row_distance myst.global 45
scoreboard players set .booth_first_row_height myst.global -4
## How much farther and higher each next row is (in tenths of a block)
scoreboard players set .booth_row_gap myst.global 5
scoreboard players set .booth_row_height myst.global 23
## How high names float above a choice's feet, and how high the instructions float above the last row's feet (in tenths of a block)
scoreboard players set .booth_label_height myst.global 19
scoreboard players set .booth_title_height myst.global 24
## How far to each side the Confirm and Skip buttons are, how high they are, and their size (in tenths of a block)
scoreboard players set .booth_button_side myst.global 40
scoreboard players set .booth_button_height myst.global 9
scoreboard players set .booth_button_width myst.global 16
scoreboard players set .booth_button_tall myst.global 5
## How much space around each choice can be clicked (in tenths of a block)
scoreboard players set .booth_hitbox_width myst.global 8
scoreboard players set .booth_hitbox_height myst.global 22
## How close the click boxes are, compared to what they cover (in percent). Phones can only tap within about 3 blocks.
scoreboard players set .booth_hitbox_percent myst.global 36
## How far away highlighting works in a booth (in tenths of a block). Has to reach every click box.
scoreboard players set .booth_aim_steps myst.global 40
## How long after a click in a booth before another one counts (in ticks)
scoreboard players set .booth_click_gap myst.global 5
## How far a player can move in a booth before being pulled back (in tenths of a block). Click boxes only line up when they're close to the center.
scoreboard players set .booth_leash myst.global 1
## How often the particles and actionbar in a booth update (in ticks)
scoreboard players set .booth_refresh myst.global 5
