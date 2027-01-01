# Murder Mystery: Game Spec

The rules of the game and how to build them. Part 1 teaches the game in the order a new player would learn it. Part 2 covers implementation. Nothing here is implemented yet.

Last updated: 2026-12-29.

**Keeping this up to date:** when a rule changes, edit it here. Move dropped rules to [Old Mechanics](#old-mechanics) instead of deleting them.

**Labels:**
- No label: a decided rule.
- **(default)**: a detail filled in so the spec is complete. Nobody has decided it, so change it freely.
- **(proposed)**: an idea that hasn't been agreed.
- Anything still undecided is listed under [open questions](#open-questions).

---

# Part 1: How to play

## 1. The idea
You're in a mansion with a group of characters, and two of them are killers. Each round you explore, shake hands, and gather clues. Then everyone meets at dinner to argue and vote someone out.

- For about 4–6 players, plus NPCs.
- Inspired by Among Us (real-time play) and Blood on the Clocktower (unreliable information).
- **Design goal:** kills are easy to hide, much more so than in Among Us, so the game is mostly solved through information and alibis.

## 2. Who's in the game
- **Character:** any player or NPC. Rules that say "character" apply to both.
- **Good characters** try to find the killer. Most have a [role](#8-roles) with an ability.
- **Killers** are the evil characters. There are always exactly two, in every game and preset, and everyone knows there are two. They're chosen secretly at random, and every player and NPC has the same chance. They can be NPCs, so it's possible that no human player is evil.
- Each killer gets a [class](#killer-classes) chosen at random: **Butcher** or **Witch**. Both killers can share a class.
- Killers know who each other are. An NPC killer won't try to kill another killer.
- **NPCs** mimic players in almost every way: they wander, shake hands, have roles, report bodies, vote, die, and can be banished. The main differences are that their roles are public and that players can [control](#controlling-npcs) them.
- **Roles** are handed out with equal chance across players and NPCs. The one exception is the Slayer, who is always a player.
- **NPC roles are public** and shown on their name tag. An NPC killer shows a bluff role instead.
  - A bluff role is never the Recluse.
  - A bluff role is never the Slayer, because NPCs can't be the Slayer. **(default)**
  - An NPC Recluse shows as Innocent, because that's what it thinks it is. **(default)**
- Player identities are always displayed, except while a killer is using [Mimic](#mimic).

## 3. How to win
- **Good wins** when every killer is dead or banished.
- **Evil wins** when the number of living good characters is less than or equal to the number of living killers. NPCs count, ghosts don't.

## 4. How a round works
Each round has three phases. Abilities reset at the start of every round.

| Phase | Length | What happens |
| --- | --- | --- |
| **1. Night** | 2–3 minutes, or until a body is found | Everyone is muted (but the game still plays fine if people talk during night). Explore, collect coins, and shake hands. The killer acts. |
| **2. Daybreak** | Up to 30 seconds; ends early once everyone has chosen | Everyone goes to their own [booth](#choice-booths). They give their [trust](#befriending-npcs) to an NPC, and characters with a "Handshake choose" ability pick their targets. Anyone who [controls an NPC](#controlling-npcs) picks its targets too. |
| **3. Dinner** | 2–3 minutes of discussion, then 20–30 seconds to vote **(default)** | Everyone discusses at the dining table, votes in their booth, then returns to the table for the result. |

There is one voice channel and there are no private conversations.

### Choice booths
Making choices is always kept separate from interacting with other people. Shared places are for people, and booths are for choices.

- Every player has their own private booth, where nobody can see or hear them choose.
- Everyone goes to a booth, even without an ability, so it never reveals who has one.
- In the booth, the heads of the characters you can choose are in front of you, each with a checkbox. Punch or tap one to tick or untick it.
- **Confirm** only works with exactly the right number ticked.
- **Skip** picks at random. In a vote, it votes for nobody.
- If time runs out, a full set of ticks counts as your choice, even without confirming. Anything else counts as a skip.
- Punching in a booth never counts as a tap or a handshake.
- At Night there are no menus. Abilities use [hotbar slots](#activating-abilities), and reporting happens at the body.

## 5. Handshakes
Handshakes are the most important action in the game. Most information comes from them.

- **Tap:** you punch a character. It deals no damage, and it counts even if they don't punch back.
- **Handshake:** you tap each other, within 3 seconds.
- A handshake never reveals what it did. Many abilities are hidden inside them.
- Shaking hands with the same character again in a round doesn't count twice.
- NPCs return a tap after a short delay. They also start handshakes, and try to shake every character's hand they can.

**Using a tap ability:** an ability that says "tap someone" must be armed first, so an ordinary handshake can't set it off. Every character carries the same item for arming, so holding it reveals nothing. The first test will try [hotbar slots](#activating-abilities) instead of an item. **(proposed)**

### Handshake cooldown
- After a handshake, both characters go on cooldown for 10 seconds **(default)**.
- While on cooldown, you can't start a tap, but you can still tap back someone who just tapped you.
- This applies to every mechanic that uses taps, including Slayer, the knife, Poison Tap, and Curse.
- A tap that nobody returns doesn't start the cooldown. **(default)**
- NPCs follow the same cooldown. **(default)**

### Handshake choose N
Some roles have "Handshake choose N":
1. During Night, the game lists every living character you shook hands with this round. Ghosts never appear on it.
2. In Daybreak, you pick N names from that list.
3. Your ability applies only to the names you picked.

*Example: the Cleric has "Handshake choose 3". They pick three names and learn whether any of those three are evil.*

If your list has fewer than N names, you get no information that round.

### Befriending NPCs
Trust decides how NPCs vote, and who controls their abilities.

**Earning trust**
- Each Night, you earn trust equal to the number of unique characters you shook hands with that Night. There's no cap.
- Coins earn extra trust. See [Coins](#coins).

**Giving trust**
- In Daybreak, each human gives all of their trust to **one** NPC they shook hands with that Night. If they skip or run out of time, it goes to a random one.
- It takes effect right away, so it counts for that night's vote. **(default)**
- If you didn't shake hands with an NPC, you lose that trust.
- Ghosts and killers can befriend NPCs too.
- If an NPC dies, all trust with it is lost.

**Following**
- Each NPC follows the human who has the most trust with it, and gives that human its vote.
- To take an NPC from someone, you need more trust than they have. A tie changes nothing.
- An NPC must have at least 5 trust in someone before it follows them.
- If the top humans are tied, it randomly picks who to follow.
- Name tags show who each NPC follows. Exact trust numbers are hidden, and you see only your own.
- Evil NPCs follow the same rules, so their votes don't give them away.

### Controlling NPCs
- If an NPC follows you and your trust with it reaches the **control threshold**, you control it.
- At Daybreak, you pick its ability targets from its own handshake list that Night. This is optional: if you skip, it picks at random.
- The threshold is 2 * (#of characters - 1). Innocents and killers need only 1 * (#of characters - 1). Killers get the discount depending on what bluff they choose.
  - The Recluse needs only 5 too, or the higher threshold would tell them they aren't Innocent. **(default)**
- Controlling an NPC killer works the same way: you still get the menu for its bluff role, but the answer is a 50/50 yes or no. Nothing tells you it's fake.
  - It needs as many handshakes as the real role to get an answer. **(default)**
- Uncontrolled NPCs use basic, mostly random logic.

### What NPCs say at Dinner
- NPCs aren't questioned. At Dinner, each living NPC publicly announces its role and results.
- An NPC killer announces its bluff role. Its results are a 50/50 yes or no, and match what its controller was told. An uncontrolled one also gives 50/50 results. **(default)**

## 6. Coins and tasks
### Coins
Coins give everyone a small reason to move around the map. They stand in for tasks until Phase 3.

- Coins appear around the map during Night.
- Every 10 coins turn into 2 [trust](#befriending-npcs), which you give away in Daybreak with the rest.
- Leftover coins carry over between rounds. **(default)**
- Killers can collect coins too, so not collecting them isn't suspicious. **(default)**
- Ghosts can't collect coins. **(default)**

### Tasks (Phase 3)
**On hold.** We're ignoring tasks for now.

Tasks replace or join coins later. They put you at risk while you do them.

- A task covers your screen, so it's hard to see the killer coming.
- You can close a task at any time, but closing it early means starting it over.
- Each task takes about 10–20 seconds.
- Finishing tasks doesn't win the game. What it earns is undecided.

## 7. Dinner and voting
1. Everyone is moved to their seat. Seats are assigned at random at the start of the game and never change.
2. Most information abilities give their results at Daybreak, right before Dinner. The Host and Sommelier get theirs during Dinner.
3. Each living NPC announces its role and results.
4. Everyone eats and discusses. There's nothing to choose during this part.
5. Everyone goes to their [booth](#choice-booths) and picks one character to vote for, or skips. Nobody sees a vote being made.
6. The votes are counted:
   - A living human's pick counts as 1 vote, plus 1 for each living NPC that follows them.
   - A ghost's pick counts only for the NPCs that follow them. Ghosts have no vote of their own.
   - An NPC that follows nobody doesn't vote.
7. Everyone returns to the table for the result. The character with the most votes is banished. If there's a tie, or "skip" wins, nobody is banished.
8. The game never reveals whether a banished character was a killer. A banished killer becomes a ghost and can keep influencing the vote.

## 8. Roles
Every good character gets one role. Each role other than Innocent appears at most once.

| Role | When | Ability |
| --- | --- | --- |
| Innocent | – | None. |
| Recluse | Always | Thinks they're Innocent. Registers as evil if uncorrupted. |
| Slayer | Night | Tap someone. If they're evil, they die; otherwise the Slayer dies. |
| Cleric | Daybreak | Handshake choose 3. Learns whether any of them are evil. |
| Housekeeper | Daybreak | Handshake choose 2. Learns whether either of them used an ability this round. |
| Doctor | Daybreak | Handshake choose 2. Learns whether either of them was corrupted this round. |
| Host | First Dinner only | Learns whether the two killers sit on the same half of the table or opposite halves. |
| Sommelier | Dinner | Picks anyone at the table. Learns whether either of that character's seat neighbours is evil. |
| Heir | After a banishment | Gains the ability of the last character voted out. If that character was evil, the Heir becomes an Innocent. |

**Details**
- **Recluse:** also registers as evil to the Slayer, so an uncorrupted Recluse dies to them.
- **Host:** works once per game. Corruption flips the answer.
- **Sommelier:** can use it every Dinner. Corruption flips the answer. Not in the MVP.
- **Housekeeper:** "used an ability" means a Slayer tap, a Handshake choose, or anything the killer did other than an ordinary handshake. Handshake abilities only count if the right amount of handshakes is reached.
- **Heir:** starts using the new ability next round, and changes again after each banishment.
  - Becoming an Innocent looks the same whether the banished character was evil or an Innocent, so it doesn't prove they were a killer.

**Candidate roles (proposed):** Last Contact (learns whether a handshake partner was the last to shake hands with someone who died), Seamstress, Sensor, Flowergirl, yes/no Undertaker, Raven, Oracle, Lookout, Mourner (if a character they shook hands with that Night dies, learns who the direct attacker was; for a Curse, that's the character who carried it, not the Witch).

## 9. Death and ghosts
- A dead character leaves a body. Finding a body ends Night.
- The dead character enters a "spectator" state that's pinned to the body's location. This lasts until they become a ghost at dinner.
- Everyone learns how each character died, so players can work out which alibis apply.
- **Loud kills** leave evidence, and each shows its own cause of death **(default)**:
  - The Knife plays a sound within a radius.
  - Death Aura shows evoker particles at the victim's feet.
- **Quiet kills** all show the same cause of death and leave no trace: Poison Tap, Curse, and the Slayer's kill, which is silent. This lets killers bluff as the Slayer on quiet deaths.
- A body is found when a living character comes within 4 blocks and presses the report button. Killers and NPCs can report too.
- Dead players become ghosts. They stay in the game and can still speak.
- Ghosts have no spectator powers. They walk through the world the same way they did as players.
- Ghosts lose their role's powers and can't use abilities.
- Ghosts are muted during Night like everyone else.
- Ghosts can shake hands, and can befriend NPCs to gain votes.
- Ghosts can't be the target of any ability:
  - Their names don't appear in Daybreak.
  - If someone uses a tap ability on a ghost, they're told it failed. The ability isn't used up.
- Ghosts have no vote of their own, only the votes of NPCs that follow them.

## 10. Playing the killer
**Cooldown:** killers can't use any killer ability for the first 10 seconds of each Night. There's no rule against reporting your own kill, because a very fast report is suspicious on its own.

**Kill limit:** one kill per round per killer, shared across all methods. This keeps the focus on information. Switching to kill cooldowns is a possible future change **(proposed)**.

### Killer classes
Each class has one loud method and one quiet method. See [Death and ghosts](#9-death-and-ghosts) for the evidence each one leaves.

| Class | Loud | Quiet |
| --- | --- | --- |
| **Butcher** | Knife | Poison Tap |
| **Witch** | Death Aura | Curse |

| Method | How it works |
| --- | --- |
| **Knife** | Kills in one hit. The knife is shown, and it makes a sound that nearby characters can hear. Holding right click allows the butcher to throw the knife like a boomerang (phase 3 only) |
| **Poison Tap** | Delivered through a tap, so the victim doesn't have to tap back. The victim dies 20–30 seconds later, or 10 seconds before Night ends, whichever comes first. The victim isn't told they're poisoned until they die, and nothing about the tap looks or sounds different. |
| **Death Aura** | A random character within 5 blocks dies. If nobody is in range, it fails, the Witch is told, and the round's kill isn't used up. |
| **Curse** | The Witch taps someone, who carries the curse without knowing. The next character they complete a handshake with dies. If they shake no one, it fades at the end of Night **(default)**. It uses the round's kill once placed **(default)**. |

### Mimic
Both classes can use Mimic. **(default)** It's separate from the kill methods, so the killer chooses whether to use it for each kill.

- Your skin matches the skin / head of another player. This lasts for 10-20 seconds.
- The killer can strike while mimicking.
- It can't be used again for 30 seconds after it ends. **(default)**
- It doesn't use up the round's kill, and still works after it. **(default)**

### Kill timing
- If Night ends before a poison tap kills its victim, the poison fails silently, and the victim survives.
- Someone who dies during Night doesn't pick targets for their own ability in Daybreak. They can still pick for an NPC they control. **(default)**

### NPC killer
An NPC killer gets one kill per round, like any killer. It uses the first of its class's methods whose condition is met:

1. **Death Aura:** when 4 or more characters are in its room.
2. **Knife:** only while mimicking.
3. **Poison Tap:** on a tap, preferring whoever has shaken the most hands that Night.
4. **Curse:** the same as Poison Tap. **(default)**

A player who controls an NPC killer has no say in its kills.

**In Phase 1** there's no Mimic or Witch, so an NPC killer uses these rules instead:
1. **Knife:** when exactly one other character is within 8 blocks, and that character isn't the other killer. **(default)**
2. **Poison Tap:** otherwise, on a tap, with the same preference as above. **(default)**

See [NPC behavior](#npc-behavior) for how it moves and finds targets.

## 11. Corruption: when information is wrong
A corrupted character's ability doesn't work properly, and they aren't told.

- **Drunk** is a condition, not a role, and is the only cause of corruption. At the start of each Night, the game secretly makes one random living good character with an ability Drunk.
- **Drunk** can only be applied to good characters with non-innocent roles.
  - The Recluse counts as having an ability. Innocents, an Heir who hasn't gained an ability, and a Host after the first Dinner don't. **(default)**
  - If no such character is alive, nobody is Drunk that round. **(default)**
- **Duration:** one round, until the end of Dinner. Then a new character is picked.
- **Effects:** information roles get the **opposite** answer. Active abilities silently fail, except the Slayer's.
- A corrupted Slayer's tap always kills the Slayer.
- A corrupted Recluse registers as good.
- Killers can't choose who is corrupted.

---

# Part 2: Implementation

## 13. Constraints
- Minecraft Java 26.3 datapack and resource pack, namespace `myst`.
- **Bedrock players through Geyser must be able to play.** Test every feature on a phone before building on it.
- Voice happens outside the datapack. The game shows when to mute, and players mute themselves. **(default)**

## 14. Game states

```
LOBBY -> SETUP -> NIGHT -> DAYBREAK -> DINNER -> VOTING -> RESULT -> NIGHT (next round)
                    \          \          \
                     +----------+-----------+--> END
```

| State | On enter | Leaves when |
| --- | --- | --- |
| LOBBY | Reset everything | An admin starts the game |
| SETUP | Spawn NPCs, assign seats, both killers and their classes, and roles, then tell each player their role | Finished |
| NIGHT | Reset round data, make one random good character with an ability Drunk, start the timer | The timer ends or a body is found |
| DAYBREAK | Resolve pending kills, and move everyone to their booths to choose targets and give trust | Everyone has chosen or 30 seconds pass, results have been shown, and trust is added |
| DINNER | Move everyone to their seats, give the Host their result (first Dinner only), and have NPCs announce theirs | The discussion timer ends |
| VOTING | Move everyone to their booths to vote | The voting timer ends |
| RESULT | Move everyone back to their seats, count the votes, and banish the chosen character | The result has been shown |
| END | Announce the winner and reveal all roles | An admin resets the game |

Check the win conditions after every death and banishment.

**Avoid leaking roles in Daybreak:** every human goes to a booth and gives trust. If Daybreak ends early, roles without a Handshake choose should still get a dummy ability choice, or how long people take would give roles away. **(default)**

## 15. Order of resolution
At the end of Night:
1. Resolve pending Poison Taps, and clear unused Curses.
2. Collect Handshake choose picks, including picks for controlled NPCs. Anyone who skipped or ran out of time gets random picks, and so do NPCs without picks.
3. Record who used an ability, including this phase's picks.
4. Work out each information role's true answer. For NPC killers, pick yes or no at random instead.
5. Flip the answer if that character is corrupted.
6. Add the trust given in the booths, then update who each NPC follows and who controls it.
7. Show the results in the booths, then start Dinner.

After voting:
1. Count the votes, using who each NPC followed when Dinner started.
2. Banish the chosen character, if any.

## 16. Data to track

| Per character | Per round | Per game |
| --- | --- | --- |
| ID, player or NPC, alive | State and time left | Killers and their classes |
| Real role and shown role (including bluff roles) | Handshake pairs | Seats |
| Corrupted | Taps, with time and target | Last banished character |
| Used an ability | Kill used | Round number |
| Trust not yet given | Pending Poison Tap and time left, Curse carrier | Settings |
| Ability armed, handshake cooldown left | | |
| Choices, vote | Bodies, with cause of death | |
| Coins | Trust picks | Trust between each human and NPC |
| | | Who each NPC follows, and whether they control it |

Shown role differs from real role for the Recluse, who sees "Innocent", and for NPC killers, who show a bluff role.

**Settings to keep easy to change:** phase lengths, handshake window, handshake cooldown, coins needed for trust and trust gained, control thresholds, killer cooldown at the start of Night, Mimic length and cooldown, Poison Tap delay, aura radius, knife sound radius, body discovery range, and number of NPCs.

## 17. Technical notes
- **Handshakes:** detect real punches with advancements, and use Resistance and knockback resistance so they do nothing. Interaction entities can't be used this way, because commands can't make anything ride a player. See [DESIGN.md](DESIGN.md#handshakes) for how this works now.
- **Activating abilities:** see [below](#activating-abilities).
- **NPCs:** mannequins that move along a waypoint graph with simple hard-coded behavior.
- **NPC movement:** place waypoints in each room, plus doorway points linking rooms.
- **NPC skins:** the mannequin `profile` can point to a resource pack texture. Bedrock players through Geyser probably won't see those; skins hosted on Mojang's servers are more likely to work.
- **Mimic:** a datapack can't change a player's skin. Make the killer invisible without particles, hide their name tag, turn off the locator bar, and keep a mannequin with the copied player's `profile` on top of them. Untested, especially its smoothness and how it looks on Bedrock.
- **Chest tasks:** check where items end up, not clicks, because tapping an item on Bedrock touch controls may only select it. Datapacks can't stop a chest from being closed.
- **Choice booths:** build the booths far away and spaced apart, so the map doesn't need them. A datapack can't show an entity to only one player, which is why choices need private booths. The choices aren't tagged as characters, so punching them isn't a tap. Built, but not tried in game yet. See [booths](specs/booths.md).
- **Dialog tasks and menus:** these are the fallback if booths don't work. Geyser rebuilds dialogs as plain Bedrock menus without columns, widths, or item icons, so everything must work with text and buttons alone. A chest screen is the only way to get a grid on Bedrock without a resource pack.
- **Test early on Bedrock:** punch detection, Mimic, and particles shown to specific players.

### How characters look
- Every character has a different player head, which is how [booths](specs/booths.md) show them. There are at most 15 characters.

Every player is invisible and wears a full set of leather armor in their own color. Colors tell characters apart, and nothing here needs a resource pack. Only a [test](TESTING.md#2-outfits) of it is built.

- NPCs look the same way, so they blend in with players. **(default)**
- **Mimic gets simpler:** the killer can swap their armor color for someone else's, instead of hiding inside a mannequin. **(proposed)**
- **To check:** the game normally hides an invisible player's name tag, so the test adds a floating name that follows each character.
- **To check on Bedrock:** whether armor shows on an invisible player, and whether the colors are right.

### NPC behavior
Not built yet, except returning taps. NPC logic stays simple, and is based on which characters are nearby and how many there are.

**Moving**
- An NPC picks a random waypoint within about 2 rooms, walks there, and waits a little before picking the next one.
- Mannequins have no AI, so the datapack pushes them with `Motion` every tick. This is smooth on Java and Bedrock, and they step up stairs by themselves.
- Each waypoint lists its neighbors, so a trip is one or two hops and never needs a map-wide search. **(default)**
- NPCs never leave the waypoint paths, so they can't walk through walls. To reach a character, they walk to a waypoint near them. **(default)**
- An NPC that makes no progress for a few seconds goes back to its nearest waypoint. **(default)**

**Sensing**
- NPCs detect and count the characters within a set distance.
- They can sense characters through walls, so the game doesn't need to know where rooms are.
- Each NPC remembers who it shook hands with this round.

**Acting**
- **One movement state at a time:** walking, waiting, approaching, seated, or dead. Shaking hands is separate, so NPCs don't have to stop for it.
- **Handshakes:** NPCs return every tap. They also sometimes tap someone nearby whom they haven't shaken hands with this round. Without this, NPCs would never shake hands with each other, and an NPC Cleric would need three humans to tap it.
- **Reporting:** an NPC near a body reports it after a short delay.
- **Daybreak:** an NPC with Handshake choose picks random names from its own list. NPCs don't need booths.
- **Dinner:** it announces its role and results, then votes with whoever it follows. If it follows nobody, it doesn't vote.

**NPC killers**
- They move and shake hands like any other NPC, and pick targets using the [NPC killer](#npc-killer) rules.
- They follow the normal kill limit and the cooldown at the start of Night, and never target the other killer.
- They show a bluff role, and announce a 50/50 result if that role gives one.

### Activating abilities
Players need to choose and use abilities without anyone else noticing. None of this is built yet, except tests of [slots](TESTING.md#3-slots) and [hidden items](TESTING.md#7-hidden-items).

**Decided**
- The first test uses [slot detection](#option-slot-detection-first-test).
- Players only see slots for abilities they have. Every other slot does nothing, so players have a safe place to rest.
- We don't need to protect against players looking at each other's screens.
- A tap ability arms after about half a second on its slot, and disarms when you leave the slot.
- Tapping someone back while armed uses the ability too, so a killer can poison someone who started the handshake.
- The game needs a way to detect using an ability that has no tap, such as Mimic or Death Aura. With slot detection, staying on its slot for 1.5 seconds counts as using it. Switching away first cancels it.
- The knife is a real item in slot 1. It's visible and can kill as soon as you select it. Empty slots and ability slots go to the right of it, so nobody has to scroll past the knife to use an ability.

**Options compared**
| Option | What others see | Bedrock | Main cost |
| --- | --- | --- | --- |
| **Slot detection** (first test) | An empty hand | Needs nothing extra for plain text | Less satisfying than clicking an item |
| **Hidden items** | Nothing on Java, but the arm may sit differently | Needs a pack, mappings, and held models that may not work | The most work |
| **Mix of both** | Same as hidden items | Same as hidden items | Everyone needs hidden items, not just killers |
| **Same visible item in every slot** | The same item in every hand | Works without a pack | Slots can only be told apart by name |

The knife is a real, visible item in every option.

#### Option: slot detection (first test)
Each ability belongs to a hotbar slot, and the slots stay empty. The game reads the selected slot, from 0 to 8, without needing another datapack:

```mcfunction
execute store result score @s myst.slot run data get entity @s SelectedItemSlot
```

An empty hand can't detect a right click, so selecting the slot is what activates it. Anything here that isn't listed under Decided is a **(default)**:
- **Layout:** slot 1 is the knife, or empty for everyone else. Slot 2 is always empty, as a safe place to rest. Abilities start at slot 3.
- **Tap abilities** (Poison Tap, Curse, Slayer): select the slot, then punch.
  - A knife hit never counts as a tap. If the round's kill is used or on cooldown, it does nothing.
  - The half-second wait means scrolling past the slot does nothing.
  - Punching before it's armed is an ordinary tap.
- **Other abilities** (Mimic, Death Aura): a countdown shows while you stay on the slot. After using one, or if it fails, you have to leave the slot and come back to try again.
  - During a cooldown, such as the first 10 seconds of Night, the countdown waits until the cooldown ends.
- **One "used" event:** whatever detects the use runs the same function for the ability. Abilities don't need to know how they were triggered, so we could switch to right-clicking items without rewriting them.
- **After an ability is used up**, its slot shows "used" and does nothing for the rest of the round.
- **Feedback** is private: the slot display changes, and a sound only that player hears plays when an ability is ready.
- **Leave and come back:** if you're already on an ability's slot when Night starts or when you reconnect, it stays off until you switch away and back. The display says "switch slots to use". No command can move a player to a safe slot, and new players start on slot 1, so this stops abilities going off without a choice.
  - This includes the knife, which stays hidden until the Butcher has switched away once.
- **Outside Night**, ability slots are off and the knife is gone.

Other timings we considered for tap abilities:
- **Arm instantly:** faster, but a punch while scrolling past counts.
- **Stay armed after leaving the slot:** you can arm early and relax, but it's easy to forget and poison someone by accident.

Other ways to trigger abilities:
- **Select, then sneak:** more deliberate, but everyone can see you crouch.
- **Right-click an item:** feels the most natural, but needs hidden items.

**What we're testing:** whether it feels good without an item to click, and how often abilities go off by accident. The wait may hurt Death Aura most, because victims can walk out of range.

#### Showing the slots
The actionbar shows what each slot does, and only that player sees it. Start with plain text, then try icons. **(default)**

- **Text:** `1 Knife · 2 Hands · [3 Poison Tap] · 4 Mimic`. Needs no resource pack.
- **Icons:** a row of pictures, one per slot, with the selected one highlighted. Each ability needs normal, selected, armed, and used versions.

| | Java | Bedrock |
| --- | --- | --- |
| **Files** | `assets/minecraft/font/default.json` and textures | `font/glyph_E2.png` in a Bedrock pack, a 16×16 grid |
| **Position** | Exact. Icons can be moved down to cover the real hotbar. | Only small nudges, so the row probably has to sit above the hotbar |

- Both packs should draw the same icon for the same character, such as `U+E200`, so one command works for everyone. Use the default font, because Geyser probably drops custom ones.
- Put the row above the hotbar on both versions, so they look the same.
- A player without the pack sees wrong or blank symbols, but nothing leaks to others.
- The [Bedrock Wiki](https://wiki.bedrock.dev/text/custom-emojis) says glyphs aren't officially supported, but are widely used. Sheets E2 to F8 are free. We haven't confirmed that they show in the actionbar.
- The actionbar fades, so it has to be resent. It also holds one message at a time, so the [handshake messages](DESIGN.md#handshakes) share the line with the slots. **(default)**

#### Option: hidden items
Items show an icon in the hotbar but nothing in the hand. The packs for Java and Bedrock are built, but nobody has checked how they look in game. See the [hidden items test](TESTING.md#7-hidden-items).

- **How it works:** the item's model uses `display_context` to pick an icon for the hotbar and `minecraft:empty` for the hand.
- **Same base item:** every hidden item is paper underneath. If something fails on Bedrock, others see identical paper instead of a secret.
- **Fillers:** holding an invisible item may raise the arm slightly. If it does, every slot needs a filler item, and NPCs need to hold one too.
- **Dropping:** dropped items show their icon, so dropping has to be blocked.
- **Activation:** right-clicking an item. We'd have to check that others see no animation.

**On Bedrock,** Geyser doesn't convert Java resource packs. It needs:
1. A Bedrock pack with the icons, in Geyser's `packs` folder.
2. [Mappings](https://geysermc.org/wiki/geyser/custom-items) from each Java model to a Bedrock item, in its `custom_mappings` folder.
3. An [attachable](https://wiki.bedrock.dev/items/attachables) for each item, with an empty model, to hide it in the hand. We found nothing confirming that an empty one works, so the test checks it.

All three are in `geyser/`. See the [README](../README.md#bedrock-pack) for installing them and adding an item.

- Without mappings, Bedrock players see identical paper with different names. That's safe, but ugly.
- **Don't use [Rainbow](https://geysermc.org/wiki/other/rainbow)'s output as is.** It makes the pack and mappings automatically, but keeps only the hotbar icon, so Bedrock players would probably see the real item in people's hands.

#### Option: mix of both
Use slots for tap abilities, and right-click a hidden item for Mimic and Death Aura. This may feel the best, because those abilities go off right away. Everyone needs hidden items for it, or the arm difference could show who has one of those abilities. Slot detection carries over, so we can add this later.

#### Geyser version
As of December 2026, Geyser acts as a Java 26.4.1 client, but the game runs on 26.3. This affects every option.
- **Paper or Spigot:** add ViaVersion to the server.
- **Fabric or NeoForge:** Geyser's mod only supports the latest Java version, so use ViaProxy or update to 26.4.1.

## 18. Development phases
Part 1 describes the full game. Each phase below is a complete, playable game that adds to the last one. Test on a phone through Geyser in every phase.

Each phase lists what we're testing and what we expect to be weak. Don't judge the game on the expected weak spots, or fix them early, unless they stop us from testing the rest.

### Phase 1: MVP
**Goal:** find out whether handshakes work as the core of the game. The rest of the MVP only exists to give handshakes a reason to matter, and is expected to be bad.

**What we're testing**
- **Do they work?** Are taps and handshakes reliable on Java and phones, and do players understand them without much explanation?
- **Do people want to do them?** Do players seek out handshakes, avoid them, or forget about them?
- **Is there a real choice?** Do players think about whose hand to shake, or just shake everyone's?
- **Do they create risk?** Does getting close enough to shake hands feel dangerous? Does Poison Tap make people wary of who taps them?
- **Do they matter at dinner?** Do people bring up who shook hands with whom, and what it told them?
- **Doubt:** does Drunk make people question information in a fun way, or stop trusting all of it?
- **NPC killers:** is it fun and fair to be killed by an NPC that can't be questioned at dinner?
- **Befriending:** is choosing who gets your trust each round an interesting decision, or a chore?

**It worked if** players talk about handshakes at dinner without being prompted, and choose whose hand to shake for a reason. If not, fix handshakes before starting Phase 2, because most of it is built on them.

**Also take notes on** phase lengths and how many rounds a game lasts, but don't tune them yet.

**Expected to be weak**
- **NPC killers are predictable**, because they follow simple rules.
- **NPCs move and act like robots**, so they're easy to tell apart from people.
- **Coins are a weak reason to explore**, because all they earn is trust.
- **Drunk lands on the same few people**, because only the Cleric, Slayer, and Recluse have abilities.
- **Innocents have little to do**, though they still give trust in Daybreak.
- **The killers' tools are limited**, because both are Butchers and there's no Mimic.

**Included as written**
- Taps and handshakes, including the cooldown and Handshake choose
- Night, Daybreak, and Dinner
- Two killers with the Knife and Poison Tap, the 10-second cooldown, and one kill per round each
- Roles: one Cleric, one Slayer, one Recluse, and everyone else is Innocent
  - Any role except the Slayer can go to an NPC.
- NPCs that [move, shake hands, report bodies](#npc-behavior), show public roles, announce results, and can be killers
- Coins
- Befriending, but only for votes. Ghosts vote through the NPCs that follow them.
- Corruption (Drunk)
- Bodies, reporting, cause of death, and the knife sound
- Starting and resetting the game with admin commands

**Simplified for now**

| Full game | MVP substitute |
| --- | --- |
| Each killer's class is random | Both killers are Butchers. **(default)** |
| NPC killers use the knife only while mimicking | They use it when only one other character is nearby. **(default)** |
| Humans befriend NPCs to win their votes and control them | Befriending only wins votes. Nobody can control an NPC. |
| Daybreak ends early once everyone has chosen | It always lasts the full time, so it can't reveal who has an ability. |
| Seats around the dinner table | Everyone is moved to a set seat, but can walk around. |

**Left out:** the Witch (Death Aura and Curse), Mimic, other roles, controlling NPCs, tasks, and resource packs for Java or Bedrock.

**Build order**
1. Tap and handshake detection, with the cooldown
2. Phases, timers, and moving everyone to dinner
3. Killers, knife, Poison Tap, bodies, reporting, and ghosts
4. Voting, banishing, and winning
5. NPC movement, handshakes, and reporting
6. Cleric, Slayer, and Recluse, for players and NPCs
7. NPC killers
8. Coins, befriending, and NPC and ghost votes
9. Drunk

**Done when** 4–6 people, including one on a phone, can play a full game from start to finish without an admin fixing anything.

### Phase 2: Full core game
**Goal:** find out whether doubt and strategy make the game deeper without making it confusing.

**What we're testing**
- **Controlling NPCs:** is it worth working toward, and do players trust what NPCs announce?
- **Ghosts:** do they stay involved by winning NPC votes, without becoming too powerful?
- **Killer choices:** do killers mix loud and quiet kills, or is one always best? Are the Butcher and Witch equally strong?
- **Mimic:** does it make alibis less certain, or make sightings worthless?
- **Learning the game:** can a new player follow it after one game?

**Expected to be weak**
- **Balance is rough.** Role strength, the number of NPCs, and cooldowns will all need tuning.
- **Mimic may look laggy or wrong**, especially on phones.
- **Coins are still a weak reason to explore**, until tasks arrive.

**Included**
- Controlling NPCs
- Random killer classes, adding the Witch with Death Aura and Curse
- Mimic
- Housekeeper, Doctor, Host, Sommelier, and Heir
- Daybreak ending early, with dummy choices to hide roles

**Done when** every rule in Part 1 works except those listed in Phase 3.

### Phase 3: Expansion
**Goal:** give the game variety, so it stays fun over many games.

**What we're testing**
- **Tasks:** do they create real risk, and is their reward worth it?
- **Replay value:** do games still feel different after five or more?

**Expected to be weak**
- **New roles need several rounds of balancing.**
- **There may be too much going on at once.** Be ready to cut features that don't earn their place.

**Included**
- Tasks (on hold)
- Candidate roles
- Custom NPC skins and other polish

**Done when** each feature has been playtested, and either kept or cut.

## 19. Difficulty presets (after Phase 3)
**Don't build these until Phase 3 is finished.** They assume every feature already works, and may change after playtesting. They're separate from the development phases: phases decide what to build first, and presets decide what to teach first.

An admin picks a preset when starting a game. Each one adds to the last.

| | Beginner | Intermediate | Expert |
| --- | --- | --- | --- |
| **Big idea** | Shake hands, gather clues, find the killer | Information can be wrong, and votes can be won | Nothing is certain |
| **Killers** | Exactly two, players or NPCs, and everyone knows it's two | Same as Beginner | Same as Beginner |
| **Killer tools (default)** | Butcher only: Knife, Poison Tap | + Mimic | + Witch: Death Aura, Curse |
| **Roles (default)** | Innocent, Cleric, Slayer | + Recluse, Housekeeper, Host | + Doctor, Heir, Sommelier |
| **Corruption** | None | Drunk | Drunk |
| **NPC votes** | None | Befriending | Befriending |
| **Other** | Tasks | + Coins | – |

- In Beginner, ghosts can talk but can't vote, because their votes come from befriending.
- **When to move up:** try Intermediate once players stop asking what their role does. Try Expert once they lie about their roles confidently.

# Open questions
None of these matter yet.

- What do tasks earn, if they're added?
- What happens when an Heir gains the Slayer as an NPC, or the Host after the first Dinner?
- Should an NPC Heir's name tag update? If a banished NPC showed a role like Cleric and the Heir then becomes Innocent, that proves the NPC was a killer.
- Can a Curse or Death Aura kill the other killer?

# Old Mechanics
Not part of the current game. Kept for reference only: **don't implement or suggest these** unless the user asks to bring one back.

## Food, hunger, and sleep
- **Poisoned food:** the killer interacted with food, and the next person to eat it was poisoned (in one version, killed).
- **Hunger:** players who didn't eat became hungry. Their information was wrong and they could only interact with food. A later version had food reset abilities instead.
- **Sleep** mechanics.
- **Permanent Drunk:** one person started drunk, and their information was wrong for the whole game.

## 12. Clues from the mansion
None of these are being built. The ideas were:
- A map device, such as room occupancy counts or a snapshot at each death
- Physical traces, such as particles trailing players from certain rooms
- Player-built redstone surveillance
- Examining bodies
- Information based on dinner seating

## Drugging
- A killer chose who became corrupted, by arming it and tapping someone. They could drug one character per round, and it took effect right away.
- It had the same effects as Drunk, which is still in the game.

## Complex roles
- **Drunk (as a role):** thinks they have a role but is actually Innocent. All their information is false.
- **Detective:** has a crossbow that kills its target. If the target was good, the Detective also dies. If poisoned, the Detective dies anyway.
- **Fool:** survives their first death.
- **Fortune Teller:** each round, shakes hands with two players and learns whether one of them is evil.
- **Clerk:** once, shakes hands with two players and learns the role of one, without knowing which.
- **Housekeeper (count version):** activates, shakes hands with two people, and learns how many used an ability.
- **Empath:** when a meeting starts, learns the alignment counts of the two closest people.
- **Mathematician:** learns how many people were poisoned that round.
- **Undertaker:** learns the true role of anyone voted out, or whether an AI was the AI culprit.
- **Raven:** on death, learns the role of a person they choose.
- **Heir (death version):** on death, obtains the ability of any person.
- **Mayor:** if targeted by a kill, a random adjacent person dies instead. Fails if corrupted.
- **Sweetheart:** on death, a random innocent becomes corrupted. Fails if corrupted.

- **Angel:** during Night, taps someone to protect them for the round. Can't protect the same character twice in a row. Protects against the killer only, not the Slayer or votes. Nobody is told that a kill was blocked. Fails silently if corrupted.
- **Jester:** if voted out, evil wins. Is good, and registers as good.
- **Mourner (class version):** if a character they shook hands with that Night died, learned which killer class killed them (Butcher or Witch). Corruption gave the wrong class.
- **Controlled NPC Slayer:** an NPC Slayer is inactive unless controlled. The controller names a target at Dinner, and the NPC hunts them next Night.

## Number of killers
- There were one or two killers per game, and good characters weren't told how many.

## Handshake bonuses
- A short speed boost after each handshake.
- **Social bonus:** shaking hands with 3 or more unique characters made an NPC vote with you, giving you two votes. NPCs prioritized the highest handshake count.

## NPC information
- Players could ask an NPC which room it was last in, who it last saw (the closest person within 10 blocks when the meeting started), and its last three handshakes.

## Frenzy
- A random player had to kill someone within 60 seconds or die. Killers could become frenzied, or fake it.
- **Boogeyman:** a later version of the same idea.

## Masquerade (original version)
- Everyone wore an unremovable mask for 30 seconds, so the killer could kill without being identified.

## Locked tasks
- Once started, a task couldn't be left until it was completed.

## Voodoo
- The killer took a character's belonging from their room and used it at an altar to kill them.

## Possession
- The killer controlled an NPC, or a player who carried a black mark, and killed as them. The killer's own body stayed behind in a trance. The black mark was delivered through a handshake.

## Coins and speed feathers
- In the MVP, every handshake gave each living human in it 1 coin, including repeat handshakes with the same character.
- Collecting 10 coins turned them into a speed feather. Using it gave speed for 5 seconds, then it was gone. Feathers carried over between rounds.

## One trust per round
- Each round, in Daybreak, every human picked one NPC they shook hands with that round and gained 1 trust with it.
- One idea was that finishing 2 tasks in a round would earn that round's befriend pick.

## Early tool ideas
- Good: punch to protect, learn someone's alignment, learn someone's role.
- Evil: learn someone's role.
- Neutral: view how many people are in each room (now part of the map device idea).

## Trust at Dinner
- Trust was given at Dinner, before voting ended, and took effect next round. It moved to Daybreak so that everyone has a choice to make there, and handshakes matter the same night.
- Voting happened at the table during the discussion. It moved to booths, to keep choices separate from people.

## Earlier dinner and info rules
- Eating was required to vote.
- Each player secretly controlled one NPC's vote.
- Ghosts got only one vote for the rest of the game.
- NPCs voted by copying a random player, favoring players with more unique handshakes that round. Befriending replaced this.
- Cleric, Housekeeper, and Doctor learned about everyone they shook hands with that round, with a minimum of two handshakes (possibly three for the Cleric). Handshake choose replaced this.

## Disguise
- **First version:** holding the knife automatically disguised the killer for up to 10 seconds, and the knife was visible.
- **Second version:** a separate item from the knife, so the killer chose whether to use it for each kill. Mimic replaced it.
  - It hid who the killer was for up to 10 seconds. Anyone who saw them, including a victim, saw a disguised figure but not which character it was.
  - The killer could strike while disguised.
  - It could be taken off early. Either way, it then couldn't be used again for 30 seconds.
  - It still worked after the round's kill, but the killer couldn't kill again.
  - Striking without it let the killer claim to be the Slayer. Striking with it didn't, because the Slayer had no disguise.
  - To build it: make the killer invisible without particles, dress them in a costume and mask, and hide their name tag.

## Shared knife and Slayer cause of death
- Knife kills and Slayer kills showed the same cause of death, so a killer could bluff as the Slayer after a knife kill. Quiet kills now do this instead.

## Task win
- Good won if all tasks were finished. Each player had 6 tasks for the whole game, and ghosts kept doing theirs. Dropped because good could win by skipping every vote and doing tasks.
- Killers couldn't do tasks, but could fake them by standing still.
