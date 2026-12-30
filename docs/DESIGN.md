# Design

How the datapack works right now, and why it was built that way. For the rules of the game and future plans, see [GAME.md](GAME.md).

Function and file names below are in the `myst` namespace, under `datapacks/murder-mystery/data/myst/`.

## Characters
A character is a player or an NPC. Game systems like handshakes only deal with characters, so they're written once and work on both.

**Every character has:**
- the tag `myst.character`, so `@e[tag=myst.character]` finds all of them
- a unique number in `myst.id`, which is never reset or reused
- a handshake cooldown in `myst.shake_ready`
- [punch protection](#punch-protection)

`tick` runs `character/init` on any new player or NPC to set this up.

**Every character reacts to:**
| Function | Runs as | Other character's tag |
| --- | --- | --- |
| `character/on_tap` | A character whose tap was allowed, including a tap back | `myst.tapped` |
| `character/on_tapped` | A character who was just tapped | `myst.tapper` |
| `character/on_handshake` | Each of the two characters who shook hands | `myst.partner` |

When players and NPCs need to act differently, check for `myst.npc` inside these functions. Don't check for it in `handshake/`.

**NPCs** are mannequins with the tag `myst.npc`. Spawn one with `/function myst:npc/spawn {name:"Butler"}`. They stand still for now.

### Punch protection
Punches have to register without hurting or moving anyone.

- **Damage:** Resistance V cancels it. Dying removes the effect, so `tick` uses the `punch_proof` predicate to find characters without it. A tag wouldn't work, because tags stay after death.
- **Knockback:** the `knockback_resistance` attribute cancels it. We set it to 2, but the game caps it at 1, so they feel the same.

## Handshakes
Punching a character is a **tap**. If they tap back within 3 seconds, it's a **handshake**, and both go on a 10-second cooldown. On cooldown you can't start a tap, but you can still tap someone back.

### Status
| Part | Tested |
| --- | --- |
| Punching a player | The first version was playtested, but detection has changed since |
| Punching an NPC | Not yet |
| IDs, cooldowns and NPCs tapping back | Scores and tags tested on a server |
| Bedrock players through Geyser | Not yet |

### What happens on a tap
1. **Detect the punch.** An advancement runs `handshake/punch` as the player who punched. It finds the character with `HurtTime:10` who was attacked by this player, then tags the two `myst.tapper` and `myst.tapped`.
2. **Look up IDs.** `handshake/tap` gets both IDs. NPCs don't really punch, so they start here when they tap back.
3. **Pick a result.** `handshake/resolve` does one of these:
    - The other character has a live tap on the tapper: `handshake/complete`, which starts both cooldowns and runs `on_handshake` for each.
    - The tapper is on cooldown: `handshake/on_cooldown`, and the tap is ignored.
    - Otherwise: save a new tap and run `on_tapped`.

To make any character tap another from code, tag them `myst.tapper` and `myst.tapped`, then run `handshake/tap`. It removes the tags when it's done.

### How NPCs tap back
1. When an NPC is tapped, `on_tapped` runs `npc/queue_reply`, which picks a time 8 to 20 ticks later and saves it in `myst.reply_at`.
2. At that time, `npc/reply` checks every character within 4 blocks. The NPC swings its arm and taps each one whose tap on it is still live. It also uses `/damage` on them, so they flash and hear a hit like with a real punch.

The NPC has one timer, not one per character. If a second character taps it while it's waiting, it taps both back at the same time. If someone has walked away, their tap just expires.

NPCs never start a tap themselves yet.

### Scores
| Objective | Held by | Meaning |
| --- | --- | --- |
| `myst.shake_ready` | Each character | Game time when their cooldown ends |
| `myst.tap_expires` | Fake players named `.{tapper id}_{tapped id}` | Game time when that tap expires |
| `myst.reply_at` | NPCs that are waiting to tap back | Game time when they will |

### Settings
All are in `myst.global` and set in `load`. To see them all, run `/scoreboard objectives setdisplay sidebar myst.global`. To try another value until the next `/reload`, run `/scoreboard players set .npc_reach myst.global 5`.

| Setting | Name | Value |
| --- | --- | --- |
| Time to tap back | `.handshake_window` | 60 ticks |
| Cooldown | `.handshake_cooldown` | 200 ticks |
| NPC delay | `.npc_reply_min`, `.npc_reply_max` | 8 to 20 ticks |
| NPC reach | `.npc_reach` | 4 blocks |

### Decisions
- **Advancements instead of checking `HurtTime` every tick.** An advancement runs once per punch that lands, as the player who punched.
- **The advancement runs as the puncher, not the person who was hit.** Only players can have advancements, so an NPC can't detect being hit. The puncher is always a player, so this works for every character.
- **The normal damage cooldown stays.** After a character is hit, the game ignores more punches on them for half a second, so those taps don't count. We used to skip this for player attacks, but punching felt wrong. An NPC tapping back counts as a hit too, but its own tap always counts, because it doesn't rely on the punch landing.
- **Timers store when they end instead of counting down.** They only matter when someone taps, so nothing has to update them every tick. NPC replies are the exception, because they happen without a punch.
- **Taps are stored per pair, and cooldowns per character.** A tap has to remember who tapped whom, or a punch from a third person would look like a tap back. It also lets one character have several open taps.
- **No interaction entities.** Commands can't make them ride players.

### Not built yet
- A record of who shook hands with whom each round, which "Handshake choose" needs
- NPCs starting handshakes
- Coins for handshakes
