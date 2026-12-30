# Manual tests

Tests to run in game before building on each system. See the [plan](specs/first-draft.md) for why each one matters.

**Status:** tests 1 and 2 are ready. In test 2, colored armor works in game, and the rest hasn't been reported yet. Tests 3 to 6 aren't written yet, so their pass and fail lists are drafts.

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

## 3. Slots (not written)

| Do this | Pass | Fail |
| --- | --- | --- |
| Stay on an ability slot for half a second, then punch | The ability is used | An ordinary tap |
| Scroll past the slot while punching | An ordinary tap | The ability is used |
| Punch with the knife | A knife hit, and no tap | It counts as a tap, or does nothing |
| Read the slot text while moving | Easy to read, and doesn't flicker | Cut off, flickering or hidden by other messages |
| Watch the other player use an ability | You can't tell | Anything gives it away |

**If it fails:** use identical items in every slot.

## 4. Menus (not written)

| Do this | Pass | Fail |
| --- | --- | --- |
| Open a menu of player and NPC names | Every name is right | Names are missing, wrong or unreadable |
| Pick a name | The game records that character | It records nothing, or someone else |
| Make three picks in a row | Each menu opens, without names already picked | One doesn't open, or a name repeats |
| Close the menu without picking | You can open it again | You're stuck without a choice |
| Use it as a player without admin permissions | Works the same | A permission error or warning |

**If it fails:** use clickable names in chat, or a chest menu.

## 5. NPC walking (not written)

| Do this | Pass | Fail |
| --- | --- | --- |
| Watch an NPC walk between waypoints | Smooth, facing where it's going | It slides, stutters or faces the wrong way |
| Send it through a doorway and up stairs | It gets through | It clips through blocks, floats or sinks |
| Leave it for 5 minutes | It's still walking its route | It's stuck or off its path |

**If it fails:** have an invisible mob do the walking, with the NPC following it.

## 6. NPC behavior (not written)
The logic is checked in GameTest. In game, check how it looks.

| Do this | Pass | Fail |
| --- | --- | --- |
| Watch two NPCs meet | They shake hands, then walk on | They ignore each other, or stop for good |
| Tap an NPC while it's walking | It taps back, then walks on | It doesn't react, or gets stuck |
| Run 10 NPCs and check `/tick query` | Average under 50 ms per tick, with no visible lag | 50 ms or more, or visible lag |

**If it fails:** have NPCs think less often, or only shake hands at waypoints.

## Reporting a failure
Note the test, the step, Java or Bedrock, what happened, and whether it happens every time.
