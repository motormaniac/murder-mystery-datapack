# Manual tests

Tests to run in game before building on each system. See the [plan](specs/first-draft.md) for why each one matters.

**Status:** tests 1, 2 and 5 work in game. In test 5, NPCs moved with Motion are smooth on Java and Bedrock, and handle stairs well. Tests 3 and 4 are ready to play. Test 6 isn't written yet, so its pass and fail list is a draft. Test 7 is ready to play, and is the only one that needs resource packs.

## Setup
You need admin permissions and two players, ideally one on Java and one on a phone.

**Java only**
1. Create a world with cheats in the Murder Mystery Modrinth profile.
2. Run `link.bat "World Name"` from this repo.
3. In the world, run `/reload`. For a second player, open the world to LAN.

**With a phone**
1. Set up the server using the [README](../README.md#server-setup), with `repositoryInfo.branch` set to `main`.
2. Set up Geyser so it can [connect to 26.3](GAME.md#geyser-version).
3. Run `/git-pack-manager trigger-update`, then join from both devices.

**Check that it loaded:** run `/function myst:hello_world`. If a command is missing, look for errors in the server log.

## 1. Taps
**Set up**
1. `/function myst:npc/spawn {name:"Butler"}`
2. `/function myst:test/taps/start` shows how many times each character has been tapped.

**Clean up:** `/function myst:test/taps/stop`

| Do this | Pass | Fail |
| --- | --- | --- |
| Punch the other player 10 times, about a second apart, from Java and from the phone | Their count goes up by exactly 10 each time | Any missed or extra count |
| Punch the NPC once | Its count goes up by 1. It taps back within about a second, so yours goes up by 1 too. | No count, or no tap back |
| Watch yourself when the NPC taps back | You flash red and hear a hit, once, like a real punch | No flash or sound, or you lose health or get pushed |
| Punch the same target twice, very quickly | Only the first punch counts, because of the normal damage cooldown | Both count |
| Wait 10 seconds, then tap each other within 3 seconds | Both see "You shook hands with" | Only one or neither sees it |
| Start a tap right after a handshake | "You can't start another handshake yet" | A new tap starts |
| Watch health and position during all of this | No damage and no knockback | Any damage or push |

**If it fails:** fix detection before building anything else.

## 2. Outfits
**Set up**
1. Take off any armor you want to keep. The test deletes it.
2. Spawn an NPC, as in test 1.
3. `/function myst:test/outfit/start`. Run it again if someone joins or dies.

**Clean up:** `/function myst:test/outfit/stop`

Check everything on both Java and the phone.

| Do this | Pass | Fail |
| --- | --- | --- |
| Look at the other player and the NPC | Only colored armor shows | Skin shows, or armor is missing |
| Compare colors from about 15 blocks away | You can tell who is who | Two colors look the same |
| Read the names | One correct floating name each | A wrong, missing or second name |
| Watch someone sprint and jump | The name stays above them | It trails far behind or jitters |
| Try to take your armor off | It stays on | It comes off |
| Punch each other | Taps work as in test 1 | Taps are missed |
| Run `/function myst:test/outfit/body`, then step away | An armored body in your color is lying down | It stands, is invisible, or has the wrong color |

**If it fails:** tell characters apart with skins or names instead. Mimic would then need its own design.

### Player heads
Tests heads in place of leather helmets, using 4 heads that are already on Mojang's servers: a red apple, a blue squid, a yellow ocelot and a green creeper.

**Set up**
1. Copy `geyser/custom_mappings/heads.json` to the `custom_mappings` folder in Geyser's config folder.
2. Make sure `enable-custom-content` is `true` in Geyser's config, then restart the server. The log should say `Registered 4 custom skulls as custom blocks.`
3. Spawn 2 NPCs, as in test 1, so there are 4 characters with the 2 players.
4. `/function myst:test/outfit/heads`. Run it again if someone joins or dies.

**Clean up:** `/function myst:test/outfit/stop`

Check everything on both Java and the phone.

| Do this | Pass | Fail |
| --- | --- | --- |
| Look at the other player | Their head shows, with no skin under the armor | The head is missing or has a default skin, or their own skin shows |
| Look at the NPCs | The same | The same |
| Compare Java and the phone | Each character has the same head on both | A head is different or missing on one |
| Look from about 15 blocks away | You can tell the heads apart | They blur together |
| Watch someone sprint, jump and look around | The head turns with them and stays on their neck | It floats, lags or is the wrong size |
| Try to take the head off | It stays on | It comes off |
| Run `/function myst:test/outfit/body`, then step away | The body wears your head | The head is missing or wrong |

**If it fails only on the phone:** keep the leather helmets, and use heads only in booths.

## 3. Slots
**Set up:** `/function myst:test/slots/start`. It replaces whatever is in slots 1 to 4 for every player. Run it again if someone joins.

**Clean up:** `/function myst:test/slots/stop`

| Slot | What it does |
| --- | --- |
| 1 | Knife. Appears once you leave slot 1. It only shows a message and makes a sound, and doesn't kill yet. |
| 2 | Nothing |
| 3 | Poison Tap. Arms after half a second, then your next tap uses it. |
| 4 | Mimic. Used after staying for 1.5 seconds. It only shows a message. |

Used abilities come back after 5 seconds.

| Do this | Pass | Fail |
| --- | --- | --- |
| Stay on slot 3 until it says READY, then punch someone | Chat says "Poison Tap used on" | An ordinary tap |
| Scroll across slot 3 while punching | An ordinary tap | Poison Tap is used |
| Get tapped, then tap back while READY | A handshake, and Poison Tap is used | Only one happens |
| Stay on slot 4 for 1.5 seconds. Then try leaving early. | Used the first time, cancelled the second | It goes off early, or not at all |
| Hit someone with the knife | "You stabbed", a sound, and no tap | It counts as a tap, or nothing happens |
| Hit someone with the knife right after another player punches them | Note what happens. The damage cooldown will probably block it. | |
| Read the slot text while moving | Easy to read, and doesn't flicker | Cut off or flickering |
| Watch the other player use slots 3 and 4 | You can't tell | Anything gives it away |
| Look at the knife on Java and on the phone | It looks like an iron sword | It looks like anything else |
| Hit someone with the knife while another character stands right beside them | Only the target flashes red | Both do |

**If it fails:** use identical items in every slot.

## 4. Menus
**Set up**
1. Spawn at least 4 NPCs, so there are names left after three picks. The Spawn NPC egg from [test 5](#5-npc-walking) is quickest.
2. Open a layout for every player with one of these:

| Command | Layout | Expected on the phone |
| --- | --- | --- |
| `/function myst:test/menu/list` | One column of buttons | The same |
| `/function myst:test/menu/grid` | 3 columns of buttons | One column. Geyser's code ignores columns. |
| `/function myst:test/menu/dropdown` | A dropdown and a Confirm button | A dropdown, plus an extra "select action" dropdown that only has Confirm |
| `/function myst:test/menu/checkboxes` | A checkbox for each name, to make every pick at once | Switches, plus the same extra dropdown |
| `/function myst:test/menu/chest/create` | A chest where you stand, with a grid of colored chestplates | A real grid |

In the list, grid and dropdown, each player picks three characters, one menu at a time. The chest only says who you picked, and is shared by everyone. Don't put items in it, because they get deleted.

**Clean up:** `/function myst:test/menu/stop`, and `/function myst:test/menu/chest/remove` for chests.

**Compare the layouts:** which is quickest to read and tap on a phone, and which still works with 10 names?

Try everything on Java and the phone.

| Do this | Pass | Fail |
| --- | --- | --- |
| Read the menu | Every other player and NPC is listed by name, plus Skip | Names are missing, wrong or unreadable |
| Pick a name | Chat shows that name as your pick | It shows nothing, or someone else |
| Make three picks | Each menu opens by itself, without names already picked | One doesn't open, or a name repeats |
| Close the menu without picking, then click the message in chat | The menu opens again | You're stuck without a choice |
| Choose Skip | Chat says you finished | The menu opens again |
| Have two players pick at the same time | Each gets their own picks | Picks get mixed up |
| Tick more than three checkboxes | You're told it's too many, and the menu opens again | It accepts them |
| Click a chestplate in the chest, by mouse and by tapping | Chat says who you picked once, the item goes back, and nothing stays in your hand | It needs several taps, picks the wrong one, or you keep the item |
| Use it as a player without admin permissions | Works the same | A permission error or warning |

If the phone can't click the chat message, type `/trigger myst.menu`.

**If it fails:** use clickable names in chat, or a chest menu.

## 5. NPC walking
**Set up**
1. In creative mode, run `/function myst:test/walk/eggs`. It replaces slots 1 to 4 with these spawn eggs:

| Slot | Egg | What it does |
| --- | --- | --- |
| 1 | Place waypoint | Adds a waypoint, connected to the selected one, then selects it |
| 2 | Select waypoint | Selects the nearest waypoint within 3 blocks, so the next one branches from it |
| 3 | Spawn NPC | Spawns a named NPC. If there are waypoints, it moves to the nearest and starts walking. |
| 4 | Delete waypoint or NPC | Deletes the nearest one within 3 blocks. Waypoints around a deleted one are joined up. |

2. Click along a path with the first egg. NPCs walk in straight lines, so put a waypoint at each corner, on both sides of a doorway, and at the top and bottom of stairs.
3. Spawn some NPCs with the third egg.

To start NPCs that were there before, run `/function myst:test/walk/start`.

**Clean up:** `/function myst:test/walk/stop` makes NPCs stand still. `/function myst:test/walk/clear` also deletes the waypoints.

| Do this | Pass | Fail |
| --- | --- | --- |
| Watch an NPC walk between waypoints, on Java and the phone | Smooth, with moving legs, facing where it's going | It slides, stutters or faces the wrong way |
| Run next to it while sprinting | It keeps pace with you | It's clearly faster or slower |
| Watch it jump, on Java and the phone | Looks like a player jumping, and it lands before stopping | It jerks, floats or gets stuck on something |
| Send it over a full block | It jumps up | It stops, then teleports |
| Send it through a doorway and up stairs | It gets through and looks acceptable | It clips badly, floats or sinks |
| Tap it while it's walking | It stops, taps back, then walks on. Stopping is a known problem, to fix when NPCs get a real state machine. | It doesn't react, or stays stopped |
| Start the outfit test, then watch it walk | Armor and name follow it | The name lags far behind |
| Leave it for 5 minutes | It's still walking its route | It's stuck or off its path |

**Two ways to move:** we're using Motion. Teleporting was jerky on Bedrock, and is only kept for comparison. NPCs switch on their next trip.
- **Motion (default):** `/scoreboard players set .npc_use_motion myst.global 1` pushes NPCs, so they step up stairs and can't walk through blocks. If one is blocked for 2 seconds, it teleports to its waypoint.
- **Teleport:** `/scoreboard players set .npc_use_motion myst.global 0` is the original version.

**Speed and jumping**
- `.npc_speed` is 28, about the same as a sprinting player. Walking is about 22.
- `.npc_jump_chance` is 4, a 4% chance each tick on the ground. 0 turns random jumps off, and 100 makes NPCs jump constantly.
- NPCs also jump when something blocks them, so they can climb full blocks.

For example, run `/scoreboard players set .npc_jump_chance myst.global 100`.

**If it fails:** have an invisible mob do the walking, with the NPC following it.

## 6. NPC behavior (not written)
The logic is checked in GameTest. In game, check how it looks.

| Do this | Pass | Fail |
| --- | --- | --- |
| Watch two NPCs meet | They shake hands, then walk on | They ignore each other, or stop for good |
| Tap an NPC while it's walking | It taps back, then walks on | It doesn't react, or gets stuck |
| Run 10 NPCs and check `/tick query` | Average under 50 ms per tick, with no visible lag | 50 ms or more, or visible lag |

**If it fails:** have NPCs think less often, or only shake hands at waypoints.

## 7. Hidden items
**Set up**
1. On Java, use the `0-base` resource pack.
2. For the phone, install the [Bedrock pack](../README.md#bedrock-pack) and accept it when joining.
3. `/function myst:test/hidden_items/start`. It replaces slots 1 to 5 for every player. Run it again if someone joins.

**Clean up:** `/function myst:test/hidden_items/stop`

| Slot | What it is |
| --- | --- |
| 1 | Poison Tap: a spider eye icon, hidden in the hand |
| 2 | Mimic: an eye of ender icon, hidden in the hand |
| 3 | Death Aura: a blaze powder icon, hidden in the hand |
| 4 | Ordinary paper, to check that held items normally show |
| 5 | Nothing, to compare with a real empty hand |

Check everything on both Java and the phone, with each one watching the other.

| Do this | Pass | Fail |
| --- | --- | --- |
| Look at your hotbar | Three different icons, then paper | Paper in slots 1 to 3, or a missing texture |
| Hold slots 1 to 3 and look at your own hand | No item, in first and third person | An item or a missing texture shows |
| Watch the other player hold slots 1 to 3 | No item | Anything shows |
| Watch them switch between slots 3 and 5 | You can't tell which one they're on | Their arm moves or sits differently. Every slot then needs a filler item. |
| Watch them punch and right-click with slots 1 to 3 | The same as with an empty hand | Anything gives it away |
| Drop one of the items | Note what shows. Dropping will be blocked in the real game. | |

**If it fails:** keep using [slots](#3-slots), which need no packs.

## Reporting a failure
Note the test, the step, Java or Bedrock, what happened, and whether it happens every time.
