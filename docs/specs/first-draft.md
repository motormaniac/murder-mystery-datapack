# First draft: implementation plan

How to build [Phase 1](../GAME.md#phase-1-mvp). GAME.md owns the rules, and this file only covers the code.

Status: a proposal. Nothing here is built except taps, handshakes, and NPCs that tap back. Choices still to make are under [Open decisions](#open-decisions). Commands nobody has tried are under [Test first](#test-first).

## Main ideas
- **One state at a time.** `.state myst.global` holds the current game state. Each state has an `enter` and a `tick` function, and only the current one ticks.
- **Write rules for characters, not players.** Roles, kills, handshakes and votes work the same on NPCs. This also lets NPCs stand in for players in GameTest.
- **Separate choosing from doing.** A player's slot or menu and an NPC's logic both end by calling the same function, such as `kill/poison`.
- **Store end times instead of countdowns**, as handshakes already do.
- **Store round numbers instead of resetting.** "Shook hands this round" means the pair's saved round equals the current round.
- **No tunable numbers inside functions.** Every length, distance and threshold in this plan becomes a `.name` constant in `myst.global`, set in `load`.

## Folders
All under `data/myst/function/`.

| Folder | Job |
| --- | --- |
| `game/` | States, timers, setup, win check, reset |
| `map/` | Admin tools for placing waypoints, seats, spawns and coins |
| `character/`, `handshake/` | Already exist. `character/` also dresses characters in their colored armor. Later systems hook into `on_tapped` and `on_handshake`. |
| `slot/` | Reads the selected hotbar slot, arms abilities, draws the actionbar |
| `kill/` | Knife, poison, death, bodies, reporting, ghosts |
| `role/` | One folder per role, plus Drunk and "registers as evil" |
| `npc/` | Movement, sensing, and decisions |
| `menu/` | Builds choice menus and reads the answers |
| `dinner/` | Seats, announcements, votes, banishing |
| `trust/` | Coins, trust, and who each NPC follows |

## Data
| Objective | Held by | Meaning |
| --- | --- | --- |
| `myst.role` | Character | Real role |
| `myst.shown` | Character | Role they're shown as |
| `myst.slot`, `myst.slot_since` | Player | Selected slot, and when they moved to it |
| `myst.used` | Character | Last round they used an ability |
| `myst.killed` | Killer | Last round they used their kill |
| `myst.poison_at` | Character | Game time when poison kills them |
| `myst.coins`, `myst.trust_free` | Player | Coins, and trust not given yet |
| `myst.pick` | Player | Menu answer. A `trigger` objective, so players don't need permissions. |
| `myst.follows` | NPC | ID of the human it follows |
| `myst.votes` | Character | Votes received this Dinner |
| `myst.shaken` | `.{lower id}_{higher id}` | Last round this pair shook hands |
| `myst.trust` | `.{human id}_{npc id}` | Trust between them |

**Tags:** `myst.playing`, `myst.alive`, `myst.ghost`, `myst.killer`, `myst.drunk`, `myst.body`.

`.good_alive` and `.evil_alive` in `myst.global` change on each death and banishment. The win check reads these instead of counting entities, so a disconnect can't end the game.

## How each part works

### States
`tick` handles characters first, then the current state. LOBBY and END do nothing until an admin runs `game/start` or `game/reset`. NIGHT, DAYBREAK and DINNER save an end time and show it on a bossbar.

### Map
Admins place invisible markers with functions in `map/`, and the markers are saved with the world.
- **Waypoint:** the IDs of the waypoints it connects to.
- **Seat, spawn, coin spot:** a position and a direction.

A `map/check` function reports missing seats and waypoints with no connections. `game/start` refuses to run until it passes.

### Slots and taps
1. Each tick, save the selected slot. If it changed, record when.
2. A tap ability is armed once the player has been on its slot for 10 ticks.
3. On a punch, check in this order:
   1. Holding the knife: `kill/knife`. This is never a tap.
   2. The target is a body: `kill/report`.
   3. Otherwise it's a tap. If it's allowed and an ability is armed, use the ability, then continue the tap as normal.

The actionbar shows one line per player, made by `slot/draw`. Handshake messages go through it too, or they would overwrite each other.

### Death
Players never really die, because a respawn screen would interrupt the game and lose effects.
1. Summon a sleeping mannequin with the victim's armor and name, tagged `myst.body`, with the cause of death.
2. A player goes into spectator mode and is held at the body. At Dinner they return to adventure mode as a ghost.
3. An NPC is replaced by its body, and its trust is cleared.
4. Update the living counts, then check for a win.

### NPCs
NPCs need a proper state machine, built in step 6. Moving and using their hands are tracked separately, so an NPC can tap someone back without stopping.
- **Moving:** waiting, walking, or approaching.
- **Hands:** free, or about to tap back.

In the walking test, an NPC stands still until it has tapped back, which looked wrong in game.

- **Walking:** face the next waypoint and set `Motion` each tick. Gravity and stairs then work by themselves, but the mannequin can't be `immovable` while it walks. This is smooth on Java and Bedrock, while teleporting was jerky on Bedrock. Doorways must stay open. Arriving only checks horizontal distance for now, so the real version needs a height check for waypoints above each other.
- **Choosing a trip:** pick a random neighbor, then sometimes a random neighbor of that one. No route search needed.
- **Thinking:** only every 10 ticks, and on different ticks for each NPC, to limit lag.
- **Sensing:** count and pick characters by distance. Walls are ignored.
- **Approaching:** walk to a connected waypoint near the target, and never leave the path. Tap when they're in reach.
- **Tapping:** tag the two characters and call `handshake/tap`, as replies do now.

### Information and Drunk
`role/registers_evil` is the only function that decides whether a character looks evil, so the Recluse is handled in one place. Each role works out its true answer, then a shared step flips it for Drunk or picks 50/50 for an NPC killer.

### Menus
Menus are dialogs with one button per name. Each button runs `trigger myst.pick set <id>`. The Cleric's three picks are three menus in a row, which should also work on Bedrock. A chosen name isn't shown again.

If a player closes a menu, a short command in chat opens it again.

### Dinner
1. Move everyone to their seats, and have NPCs announce one at a time.
2. Open a menu to vote and a menu to give trust. Both close when time runs out.
3. Add up votes using who each NPC followed when Dinner started, then banish.
4. Add trust and update who each NPC follows.

## Build order
Each step ends with GameTest tests, and the ones marked **Play** stop for you to check in game.

| Step | Builds | Check in game |
| --- | --- | --- |
| 0 | Test script, and the [manual tests](#test-first) | **Play:** all three sessions |
| 1 | Map tools and a small test house | |
| 2 | States, timers, setup, reset | |
| 3 | Slots and arming | **Play:** does arming feel good, and does it go off by accident? |
| 4 | Knife, poison, bodies, reporting, ghosts, win check | |
| 5 | Menus, voting, banishing | **Play:** a full game with standing NPCs |
| 6 | NPC movement, handshakes, reporting, using what worked in step 0 | **Play:** do NPCs get stuck or look wrong? |
| 7 | Cleric, Slayer, Recluse, NPC announcements | |
| 8 | NPC killers | |
| 9 | Coins, trust, following, NPC and ghost votes | |
| 10 | Drunk | **Play:** 4–6 people, one on a phone |

This differs slightly from the build order in GAME.md: the map comes first, because almost everything needs positions.

## Testing
A script runs Minecraft's GameTest runner, which loads the pack in a temporary world with no players. It fails on any load error, then runs tests from a separate test datapack.

- **In GameTest:** states, timers, role assignment, information answers, Drunk, votes, trust, win checks, waypoint movement and NPC targeting. NPCs stand in for players.
- **Only in game:** punches, slots, menus, ghosts, how things look, and anything on Bedrock.

## Test first
These could change the plan, so each gets a small separate test before the real system is built. No test uses a resource pack.

| Session | Test | Check | Written |
| --- | --- | --- | --- |
| 1 | **Taps** | Java, Bedrock and NPCs can all tap and be tapped, and every punch counts once | Yes |
| 1 | **Outfits** | Invisible characters in colored armor, floating names, and a sleeping body | Yes |
| 2 | **Slots** | Arming, the actionbar text, and telling a knife hit from a tap | Yes |
| 2 | **Menus** | A menu lists changing names and returns the right one | Yes |
| 3 | **NPC walking** | Waypoints, a doorway, stairs, and whether it looks right | Yes |
| 3 | **NPC behavior** | Finding targets, shaking hands, and 10 NPCs at once. Mostly tested in GameTest. | |

Every session needs a phone connected through Geyser, so [getting one onto a 26.3 server](../GAME.md#geyser-version) comes first. Holding a dead player at their body still needs a test too, before step 4.

See [TESTING.md](../TESTING.md) for how to run each test, and what counts as a pass or fail.

## Open decisions
Each has the default this plan uses.

| Decision | Default |
| --- | --- |
| Which map do we use? | A small test house for building, with the mansion marked up later |
| How many NPCs? | Enough to reach 10 characters |
| What is the report button? | Punching the body, because it uses the same detection as taps |
| Which bluff roles can an NPC killer show? | Innocent or Cleric, even if a real Cleric exists |
| Are votes public? | Hidden until counted, then everyone sees who voted for whom |
| Can you change your vote, and does Dinner end early? | Yes, until time runs out. Dinner always lasts the full time. |
| When are deaths announced? | At the report, for every body that Night, with causes |
| How do ghosts look? | A gray name and a ghost particle |
| Can the Slayer kill every round? | Yes, once per round |
| Poison in the last 10 seconds of Night? | It fails |
| Someone disconnects? | They stay alive in the game and can rejoin |
| Someone joins late? | They spectate until the next game |
| How long is Daybreak? | 30 seconds. GAME.md says both 30 and 20. |
