# Buckshot Roulette

A separate datapack, in `datapacks/buckshot`, that recreates Buckshot Roulette for 2–4 players. There's no Dealer: players take turns shooting each other or themselves, and the last one standing wins.

Last updated: 2026-12-31.

**Status:** the rules pass their automated tests, but nobody has played it in game yet. See [what to check](#what-to-check-in-game).

## How to play
1. Add the datapack to the world, and run `/reload`.
2. Stand facing an open, flat area at least 7 by 7 blocks, and run `/function buckshot:build`. The table appears 4 blocks in front of you, and doesn't change any blocks. There can only be one, so building again moves it.
3. Each player clicks a seat. Once 2–4 are seated, anyone can click **Start**.
4. On your turn, click one of your items to use it, or click who to shoot. Look at an item to see what it does.
5. Hold sneak for 2 seconds to leave. You can't come back until the next game.

Only the two commands need admin permissions. `/function buckshot:remove` removes the table.

### Options
Set these before starting. They're kept when the datapack reloads.

| Command | Effect |
| --- | --- |
| `/scoreboard players set .charges buckshot.setting 3` | Everyone starts every round with this many charges, 0–8. -1 goes back to normal. |
| `/scoreboard players set .items buckshot.setting 4` | Items dealt per load in every round, 0–8. -1 goes back to normal. |
| `/scoreboard players set .shells_min buckshot.setting 2` | Fewest shells in a load, 2–8. `.shells_max` is the most. -1 goes back to normal. |
| `/scoreboard players set .beer buckshot.setting 0` | Removes an item. 1 brings it back. The others are `.glass`, `.cigarettes`, `.saw`, `.handcuffs`, `.phone`, `.inverter`, `.adrenaline`, `.medicine`, `.jammer` and `.remote`. |

# Rules
**Labels:**
- No label: stated by at least one source, and no source we read contradicts it.
- **(disputed)**: sources disagree. This is the version we built, and the others are under [Disputed rules](#disputed-rules).
- **(default)**: no source we read states it, so we picked something. Change it freely.

The two Buckshot Roulette wikis (Fandom and wiki.gg) block automated reading, so this follows Wikipedia, with game guides filling in what it leaves out, such as what the items do. Most sources describe playing against the Dealer, and using those numbers for multiplayer is a (default).

## Rounds
A game is three rounds. Everyone is revived at the start of each one.

| Round | Charges each | Hits to die | Items dealt per load (disputed) |
| --- | --- | --- | --- |
| 1 | 1 | 2 | None |
| 2 | 3 | 4 | 2 |
| 3 | 4 | 5 | 4 |

- Charges are your health. With none left you're still alive, but the next hit kills you.
- The last player alive wins the round. Whoever wins the most rounds wins the game, and a tie means another round with round 3's rules (default).
- **Sudden death, round 3:** once you have no charges left, your defibrillator is cut. Cigarettes stop working for you.

## Loading
1. Everyone alive is dealt random items. You can hold up to 8, and any that don't fit are lost (default).
2. The shotgun gets 2–8 shells, with at least one live and one blank. The mix is random (default).
3. Everyone sees how many are live and how many are blank, but not their order.

When the shotgun is empty, it's loaded again. Charges and unused items carry over.

## Turns
- A random player goes first each round (default). Turns go clockwise, and carry on with the next player after a reload (default).
- On your turn, use any number of items, then shoot someone.

| Shot | Live | Blank |
| --- | --- | --- |
| At someone else | They lose 1 charge, and your turn ends | Your turn ends |
| At yourself | You lose 1 charge, and your turn ends | You take another turn |

## Items
| Item | Effect |
| --- | --- |
| Magnifying Glass | Only you see whether the current shell is live or blank |
| Beer | Eject the current shell without firing. Everyone sees what it was (disputed) |
| Cigarettes | Gain 1 charge, up to the round's maximum |
| Hand Saw | The current shell deals 2 damage if it's live. Wears off once that shell is fired or ejected. Doesn't stack (default) |
| Handcuffs | Someone you choose skips their next turn. Can't be used on someone already skipping one (default) |
| Burner Phone | Only you learn the position and type of one random later shell (disputed) |
| Inverter | Turns the current shell from live to blank, or blank to live |
| Adrenaline | Steal someone's item and use it right away. Can't steal Adrenaline. Wasted after 10 seconds |
| Expired Medicine | 50% chance to gain 2 charges, otherwise lose 1 (disputed) |
| Jammer | The same as Handcuffs |
| Remote | Reverses the turn order (disputed). Only dealt while 3 or more players are alive (default) |

## Leaving
- A player who leaves, or is offline for 30 seconds, is out of the game (default).
- If only one player is left at the table, they win (default).

## Left out
The Dealer and Double or Nothing, because they're single player only.

## Disputed rules
| Rule | Other versions |
| --- | --- |
| Items per load | Wikipedia has the same numbers, but says they're dealt before every turn. The guides say before every load. Freedom251: 2–5 items |
| Beer | The Escapist implies the shell isn't revealed |
| Burner Phone | Freedom251: any later shell. The Escapist and Casino.org: any random shell |
| Expired Medicine | The Escapist: 40% to gain 2, 60% to lose 1 |
| Remote | Casino.org: you choose who goes next |

## What to check in game
The automated tests use mannequins, so these need real players:
- **Clicks:** sit down, press every button, and use items from both rows with a left click and a right click. Each should count once. Try it on a phone too.
- **Look:** the table, shotgun, items and names are readable and in the right place, and the shotgun points at whoever is being shot.
- **Secrets:** only the player who used a Magnifying Glass or Burner Phone sees the result.
- **Leaving:** holding sneak leaves the table, and disconnecting for over 30 seconds loses your seat.
- **Pace:** if anything is too fast or slow, change the delays in `load`.

## Sources
- [Wikipedia](https://en.wikipedia.org/wiki/Buckshot_Roulette)
- [The Escapist: items](https://www.escapistmagazine.com/every-item-in-buckshot-roulette-explained/)
- [Hold to Reset: items](https://holdtoreset.com/buckshot-roulette-items-and-what-they-do/)
- [Casino.org: how to play](https://www.casino.org/blog/how-to-play-buckshot-roulette-rules-items-strategy/)
- [Causal Zap: rules](https://causalzap-astro.pages.dev/en/blogs/buckshot-roulette-rules/)
- [Freedom251: turns, shells and items](https://freedom251.com/how-buckshot-roulette-works-turns-shells-items-and-shotgun-rules/)
