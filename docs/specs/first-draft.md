# First draft: implementation plan

How to build [Phase 1](../GAME.md#phase-1-mvp). GAME.md owns the rules, and this file only covers the code.

Status: a proposal. Nothing here is built except taps, handshakes, NPCs that tap back, and [choice booths](booths.md). Choices still to make are under [Open decisions](#open-decisions). Commands nobody has tried are under [Test first](#test-first).

## Main ideas
- **One state at a time.** `.state myst.global` holds the current game state. Each state has an `enter` and a `tick` function, and only the current one ticks.
- **Write rules for characters, not players.** Roles, kills, handshakes and votes work the same on NPCs. This also lets NPCs stand in for players in GameTest. See [Character interface](#character-interface).
- **Separate choosing from doing.** A player's slot or booth and an NPC's logic both end by calling the same function, such as `kill/poison`.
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
| `player/` | What only players do when an event happens, such as becoming a spectator |
| `choice/` | Saves picks for any character |
| `kill/` | Knife, poison, death, bodies, reporting, ghosts |
| `role/` | One folder per role, plus Drunk and "registers as evil" |
| `npc/` | Movement, sensing, and decisions |
| `booth/` | Builds private booths, fills them with choices, and reads the picks |
| `dinner/` | Seats, announcements, votes, banishing |
| `trust/` | Coins, trust, and who each NPC follows |

## Character interface
Players and NPCs are both characters, and share one set of functions. This matters most at Night, when they do the same things in the same places. It extends the [interface that already exists](../DESIGN.md#characters).

There are three layers:
1. **Deciding** is different for each. Players use punches, slots and booths. NPCs use their logic in `npc/`.
2. **Actions** are shared. Both call the same function to do something, and it applies the rules, such as cooldowns and the kill limit.
3. **Events** are shared, and tell a character that something happened to it.

| Actions | Runs as | Other character's tag |
| --- | --- | --- |
| `handshake/tap` (built) | Anything | `myst.tapper`, `myst.tapped` |
| `kill/knife`, `kill/poison` | The killer | `myst.tapped` |
| `role/slayer/use` | The Slayer | `myst.tapped` |
| `kill/report` | The character reporting | The body: `myst.tapped` |
| `choice/save` (built) | Anything | The picks: `myst.chosen` |

| Events | When |
| --- | --- |
| `character/on_tap`, `on_tapped`, `on_handshake` (built) | During a tap or handshake |
| `character/on_night_start` | Night begins |
| `character/on_death` | They were killed or banished |

**Rules**
- **Inheriting:** an event runs its shared part first, then `player/{event}` or `npc/{event}` if that kind needs something extra. For example, `on_death` always leaves a body, then a player becomes a spectator and an NPC is removed.
- Only events check for `myst.npc`. Actions, roles and kills never do.
- Arming is shared too. `myst.armed` can be on any character, so an NPC killer poisons someone by arming itself and then tapping, like a player does.
- Actions check their own rules and never trust the caller, so an NPC can't do anything a player couldn't.
- Daybreak and Dinner only share [picks](booths.md#where-the-character-interface-fits). How players and NPCs make them is separate.

## Subsystems
Each subsystem is built, tested and polished alone before they're combined. The rules for this are in [CLAUDE.md](../../CLAUDE.md).

| Subsystem | Folders | What its tests fake |
| --- | --- | --- |
| Handshakes | `handshake/` | Nothing |
| Ability slots | `slot/` | Abilities that only show a message |
| Kills and bodies | `kill/` | Who the killer is, and NPCs that stand still as victims |
| [Booths](booths.md) | `booth/`, `choice/` | Who can be picked |
| NPC behavior | `npc/` | A small test house, and a body |
| Round flow | `game/`, `dinner/` | Results and votes |
| Roles and Drunk | `role/` | Handshake records and picks |
| Trust and votes | `trust/` | Trust amounts and picks |

The win check is part of `game/`, and is tested with deaths set by command. Outfits and map tools are shared by all of them.

### Removing the old manual tests
The tests in [TESTING.md](../TESTING.md) were experiments, and new subsystems don't have to follow their structure. Each one is deleted, along with its section there, once the real version replaces it:

| Old test | Delete when |
| --- | --- |
| `test/menu` | Booths work in game |
| `test/taps` | Handshakes have GameTest tests |
| `test/slots` | `slot/` and `kill/` exist. Until then, `character/on_tap` and `handshake/punch_check` call it, which breaks the rule above. |
| `test/walk` | `npc/` and `map/` have taken over its movement and waypoint eggs |
| `test/outfit` | `character/` dresses characters |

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
| `myst.follows` | NPC | ID of the human it follows |
| `myst.votes` | Character | Votes received this Dinner |
| `myst.shaken` | `.{lower id}_{higher id}` | Last round this pair shook hands |
| `myst.trust` | `.{human id}_{npc id}` | Trust between them |

**Tags:** `myst.playing`, `myst.alive`, `myst.ghost`, `myst.killer`, `myst.drunk`, `myst.body`.

`.good_alive` and `.evil_alive` in `myst.global` change on each death and banishment. The win check reads these instead of counting entities, so a disconnect can't end the game.

## How each part works

### States
`tick` handles characters first, then the current state. LOBBY and END do nothing until an admin runs `game/start` or `game/reset`. NIGHT, DAYBREAK, DINNER and VOTING save an end time and show it on a bossbar.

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

### Booths
Players make every choice in a private booth, away from other people. This is a summary of the [booth plan](booths.md).
1. Build a small closed room for each player, far from the map and spaced apart, so neighbors can't be seen or heard.
2. Fill a grid with each choice's player head and name. They aren't tagged `myst.character`, so the tap system ignores them.
3. Punching or tapping a head ticks or unticks it.
4. Confirm needs exactly the right number, and Skip picks at random. When time runs out, a full set counts and anything else is a skip.
5. Move the player back, then clear the booth.

If booths don't work, use the menus from the [menu test](../TESTING.md#4-menus) instead.

### Daybreak
1. Move every human to their booth, including ghosts and anyone who died that Night.
2. Show the NPCs they shook hands with, to give trust to one. Then show the targets for their ability, if they have one.
3. Add the trust, update who each NPC follows, and show ability results before leaving the booth.

### Dinner
1. Move everyone to their seats, and have NPCs announce one at a time. Nobody chooses anything during the discussion.
2. Move everyone to their booths to vote.
3. Move everyone back, and add up votes using who each NPC followed when Dinner started. Then banish.

## Build order
Each step ends with GameTest tests, and the ones marked **Play** stop for you to check in game.

| Step | Builds | Check in game |
| --- | --- | --- |
| 0 | Test script, and the [manual tests](#test-first) | **Play:** all three sessions |
| 1 | Map tools and a small test house | |
| 2 | States, timers, setup, reset | |
| 3 | Slots and arming | **Play:** does arming feel good, and does it go off by accident? |
| 4 | Knife, poison, bodies, reporting, ghosts, win check | |
| 5 | Booths, voting, banishing | **Play:** a full game with standing NPCs |
| 6 | NPC movement, handshakes, reporting, using what worked in step 0 | **Play:** do NPCs get stuck or look wrong? |
| 7 | Cleric, Slayer, Recluse, NPC announcements | |
| 8 | NPC killers | |
| 9 | Coins, trust, following, NPC and ghost votes | |
| 10 | Drunk | **Play:** 4–6 people, one on a phone |

This differs slightly from the build order in GAME.md: the map comes first, because almost everything needs positions.

## Testing
A script runs Minecraft's GameTest runner, which loads the pack in a temporary world with no players. It fails on any load error, then runs tests from a separate test datapack.

- **In GameTest:** states, timers, role assignment, information answers, Drunk, votes, trust, win checks, waypoint movement and NPC targeting. NPCs stand in for players.
- **Only in game:** punches, slots, booths, ghosts, how things look, and anything on Bedrock.

## Test first
These could change the plan, so each gets a small separate test before the real system is built. Only the hidden items test uses resource packs.

| Session | Test | Check | Written |
| --- | --- | --- | --- |
| 1 | **Taps** | Java, Bedrock and NPCs can all tap and be tapped, and every punch counts once | Yes |
| 1 | **Outfits** | Invisible characters in colored armor, floating names, and a sleeping body | Yes |
| 2 | **Slots** | Arming, the actionbar text, and telling a knife hit from a tap | Yes |
| 2 | **Hidden items** | Items that show in the hotbar but not in the hand, on Java and Bedrock. Only needed if slots don't feel good. | Yes |
| 2 | **Menus** | A menu lists changing names and returns the right one | Yes |
| 2 | **Booths** | Aiming and punching to pick, the buttons, and moving in and out | [Yes](booths.md#testing) |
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
| Is it revealed who voted for whom? | Yes, with the result. Voting itself is private. |
| Can you change your vote, and does voting end early? | Yes, until you confirm. Discussion and voting always last the full time. |
| When does trust take effect? | Right away, so it counts for that night's vote |
| How long is voting? | 20–30 seconds |
| When are deaths announced? | At the report, for every body that Night, with causes |
| How do ghosts look? | A gray name and a ghost particle |
| Can the Slayer kill every round? | Yes, once per round |
| Poison in the last 10 seconds of Night? | It fails |
| Someone disconnects? | They stay alive in the game and can rejoin |
| Someone joins late? | They spectate until the next game |
| How long is Daybreak? | 30 seconds |
