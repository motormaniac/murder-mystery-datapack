# Booths

How [choice booths](../GAME.md#choice-booths) work, and how to test them on their own.

Status: built, and the logic passes its GameTest tests. Nobody has tried it in game yet, on Java or a phone.

## What booths do
A booth asks one player to pick exactly N characters. It knows nothing about trust, roles or votes. Those systems tag who can be picked, then read the picks.

| Question | Options | Picks | Skip |
| --- | --- | --- | --- |
| Give trust | NPCs you shook hands with this Night | 1 | Random |
| Handshake choose | Living characters you shook hands with this Night | 2 or 3 | Random |
| Targets for an NPC you control (Phase 2) | Living characters that NPC shook hands with | 2 or 3 | Random |
| Vote | Every living character | 1 | Nobody |

A player can answer several questions in a row without leaving the booth.

## For the player
- Copies of the characters stand in rows, up to 5 in each. Each has a checkbox beside its name.
- Aim at one and punch to tick or untick it. Whatever you're aiming at is highlighted.
- Ticked characters turn green and get green particles that only you can see.
- **Confirm** only works with exactly the right number ticked. Otherwise you get an error and keep your picks.
- **Skip** picks at random, except in a vote, where it picks nobody.
- If time runs out, a full set of picks counts. Anything else is a skip.
- If there are too few characters to choose from, none are shown, and you just confirm.
- All questions share one timer.

## Using it from another system
```mcfunction
# As the player. Tag the options first.
tag @e[...] add myst.option
function myst:booth/ask {question:2,picks:3,skip:"random",title:"Are any of these three evil?"}
```
1. Wait for the player to have `myst.answered`. Then ask the next question, or wait for everyone.
2. A character was picked if `.{question}_{chooser}_{choice} myst.picked_on` equals `.round myst.global`.
3. Once everyone has answered, run `booth/close_all`. It puts players back where they were. To send them somewhere else, such as their seat, teleport them afterwards.

To pick for an NPC they control, set the player's `myst.chooser` to the NPC's ID first. NPCs choosing for themselves skip booths: tag the options, run `choice/random`, then `choice/save`.

## Decisions
- **Clicks and aiming are separate.** Datapacks can't detect a punch at empty air, so an invisible interaction entity right in front of the player catches every click. A ray from their eyes finds the target. This way, distance doesn't matter.
- **Right-clicking works too**, because phones don't always send a punch. Clicks less than 5 ticks apart count as one, so holding the button doesn't flicker the checkbox.
- **Particles instead of glowing.** Other booths could see glowing through walls.
- **Names have `>` `<` around them when aimed at**, as well as a blue background, in case a device doesn't show one of them.
- **Copies aren't tagged `myst.character`**, so taps, NPCs and living counts ignore them.
- **Players can't walk.** Low barriers hold them, and they're teleported back if they get out.
- **Disconnecting is safe.** A player who rejoins continues, or is moved out if the booths have closed.
  - While they're offline their timer doesn't run, so whatever closes the booths shouldn't wait for them.

## Limits
- 8 booths and 15 choices each. `.booth_count` changes the first. More choices would need taller rooms.
- Booths can't be built twice. Run `booth/remove` first to move them or change their settings.

## Testing
**Automated:** `tests/run.sh` runs the real booth code, with mannequins standing in for players.

**In game:** spawn up to 10 NPCs, then run `/function myst:test/booth/start`. It builds booths in the sky if there are none, asks three questions, and shows your picks in chat. `/function myst:test/booth/stop` ends it early, and `/function myst:booth/remove` deletes the booths.

Check all of this on Java and a phone:

| Do this | Pass | Fail |
| --- | --- | --- |
| Enter the booth | You arrive quickly, facing the choices | A long loading screen, or you're stuck or facing a wall |
| Look around | Every name and the instructions are readable | Text overlaps, is cut off or too small |
| Aim at each character | The right one is highlighted, without delay | The wrong one, or nothing |
| Punch and right-click to tick and untick | Each click changes it once | Missed or double clicks |
| On a phone, tap a character away from the middle of the screen | Note what happens. The ray follows the middle of the screen, not your finger. | |
| Confirm with the wrong number | A clear error, and your picks stay | It continues, or you don't notice the error |
| Skip a question, then skip the vote | Random picks, then nobody | Anything else |
| Answer all three questions | You finish comfortably in 30 seconds | You run out of time |
| Have two players choose at once | Neither sees or hears the other | Anything leaks |
| Disconnect in the booth, then rejoin during and after | You can continue, or you're moved out | You're trapped |
| Shake hands right after leaving | Taps work normally | Taps are missed |

**Polished means** every check passes, and a new player can answer without being told how.

**If booths feel bad,** use the [menus](../TESTING.md#4-menus). Once booths pass, delete the menu test.
