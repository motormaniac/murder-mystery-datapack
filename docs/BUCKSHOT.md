# Buckshot Roulette: Rules

The rules of the original game, to copy in the `buckshot` namespace. Nothing here is implemented yet.

Last updated: 2026-12-31.

**Labels:**
- No label: stated by at least one source, and no source we read contradicts it.
- **(disputed)**: sources disagree. The version written here is our pick, and the others are under [Disputed rules](#disputed-rules).
- **(default)**: no source we read states it. Filled in so the rules are complete, so change it freely.

The two Buckshot Roulette wikis (Fandom and wiki.gg) block automated reading, so this follows Wikipedia, with game guides filling in what it leaves out, such as what the items do. Check the disputed rules and defaults against the game or the wiki.

## Setup
- Two sides: the player and the Dealer. Each has charges, which are their health. With none left you're still alive, but the next hit kills you.
- A game is three rounds. Win all three to win the game.

| Round | Charges each | Hits to die | Items dealt per load (disputed) |
| --- | --- | --- | --- |
| 1 | 1 | 2 | None |
| 2 | 3 | 4 | 2 |
| 3 | 4 | 5 | 4 |

- Each side can hold up to 8 items. Items that don't fit are lost (default).

## Loading
1. Deal items to both sides.
2. Pick 2–8 shells, with at least one live and one blank. The mix is random (default).
3. Show how many are live and how many are blank.
4. Load them in a random, hidden order.

When the shotgun is empty and nobody has lost, load again. Charges and unused items carry over (default).

## Turns
- The player goes first after every load.
- On your turn, use any number of items (default), then shoot yourself or your opponent.

| Shot | Live | Blank |
| --- | --- | --- |
| At your opponent | They lose 1 charge, and your turn ends | Your turn ends |
| At yourself | You lose 1 charge, and your turn ends | You take another turn |

- A side that's hit with no charges left is killed and loses the round.
- **Dying in rounds 1 and 2:** either side can respawn, with no limit. If the player dies, they replay the round (default). If the Dealer dies, the next round starts (default).
- **Dying in round 3:** the player restarts the round from the beginning. If the Dealer dies, the player wins the game.
- **Sudden death, round 3:** once a side has no charges left, its defibrillator's wires are cut. Cigarettes stop working for it, so it can't recover before the next hit kills it.

## Items
| Item | Effect |
| --- | --- |
| Magnifying Glass | See whether the current shell is live or blank |
| Beer | Eject the current shell without firing. Everyone sees what it was (disputed) |
| Cigarettes | Gain 1 charge, up to the round's maximum |
| Hand Saw | The current shell deals 2 damage if it's live. Wears off once that shell is fired or ejected |
| Handcuffs | Your opponent skips their next turn |

Hand Saws don't stack, and Handcuffs can't be used on someone already cuffed (default).

### Double or Nothing only
| Item | Effect |
| --- | --- |
| Burner Phone | Tells you the position and type of one random later shell (disputed) |
| Inverter | Turns the current shell from live to blank, or blank to live |
| Adrenaline | Steal one of your opponent's items and use it right away. Can't steal Adrenaline. Wasted if you take too long |
| Expired Medicine | 50% chance to gain 2 charges, otherwise lose 1 (disputed) |

### Multiplayer only
| Item | Effect |
| --- | --- |
| Jammer | A player you choose skips their next turn |
| Remote | Reverses the turn order (disputed) |

## Double or Nothing
- Unlocked by beating the Dealer, then taking the pills in the bathroom.
- Charges, items and shells are random. All nine single-player items are used.
- After every three rounds, leave with your winnings or play three more to double them. This repeats until you lose. Then you restart completely, or leave with cash equal to your points (disputed).
- The first win pays up to $70,000, less the longer it took.

## Multiplayer
- Up to 4 players, taking turns in a circle. You can shoot anyone at the table (default).
- A player who is killed is out. The last one standing wins (default).
- The host can change the charges, shells, item counts and allowed items.

## The Dealer
He follows the same shooting rules and uses items too. No source explains how he decides, so this is all (default):
1. If he knows the current shell, he shoots the player if it's live and himself if it's blank.
2. Otherwise he picks a target at random.

## Disputed rules
| Rule | Other versions |
| --- | --- |
| Items per load | Wikipedia has the same numbers, but says they're dealt before every turn. The guides say before every load. Freedom251: 2–5 items |
| Losing Double or Nothing | Casino.org: you leave with nothing |
| Beer | The Escapist implies the shell isn't revealed |
| Burner Phone | Freedom251: any later shell. The Escapist and Casino.org: any random shell |
| Expired Medicine | The Escapist: 40% to gain 2, 60% to lose 1 |
| Remote | Casino.org: you choose who goes next |

## Sources
- [Wikipedia](https://en.wikipedia.org/wiki/Buckshot_Roulette)
- [The Escapist: items](https://www.escapistmagazine.com/every-item-in-buckshot-roulette-explained/)
- [Hold to Reset: items](https://holdtoreset.com/buckshot-roulette-items-and-what-they-do/)
- [Casino.org: how to play](https://www.casino.org/blog/how-to-play-buckshot-roulette-rules-items-strategy/)
- [Causal Zap: rules](https://causalzap-astro.pages.dev/en/blogs/buckshot-roulette-rules/)
- [Freedom251: turns, shells and items](https://freedom251.com/how-buckshot-roulette-works-turns-shells-items-and-shotgun-rules/)
- [Double or Nothing update notes](https://mikeklubnika.itch.io/buckshot-roulette/devlog/664608/v11)
