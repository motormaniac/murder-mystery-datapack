# Murder Mystery: Game Spec

The rules of the game and how to build them. Part 1 teaches the game in the order a new player would learn it. Part 2 covers implementation. Nothing here is implemented yet.

Last updated: 2026-12-25.

**Keeping this up to date:** when a rule changes, edit it here. Move dropped rules to [Old Mechanics](#old-mechanics) instead of deleting them.

**Labels:**
- No label: a decided rule.
- **(default)**: a detail filled in so the spec is complete. Nobody has decided it, so change it freely.
- **(proposed)**: an idea that hasn't been agreed.
- Anything still undecided is listed under [open questions](#open-questions).

---

# Part 1: How to play

## 1. The idea
You're in a mansion with a group of characters, and some of them (1-2) are killers. Each round you explore, shake hands, and gather clues. Then everyone meets at dinner to argue and vote someone out.

- For about 4–6 players, plus NPCs.
- Inspired by Among Us (real-time play) and Blood on the Clocktower (unreliable information).
- **Design goal:** kills are easy to hide, much more so than in Among Us, so the game is mostly solved through information and alibis.

## 2. Who's in the game
- **Character:** any player or NPC. Rules that say "character" apply to both.
- **Good characters** try to find the killer. Most have a [role](#8-roles) with an ability.
- **Killers** are the evil characters. There are one or two per game, chosen secretly at random. Good characters aren't told how many. They can be NPCs, so it's possible that no human player is evil.
- Killers know who each other are. An NPC killer won't try to kill another killer.
- **NPCs** mimic players in almost every way: they wander, shake hands, have roles, report bodies, vote, die, and can be banished. The only exceptions are technical limitations.
- Player identities are always displayed, except while a killer is [disguised](#disguise) or using Mimic.

## 3. How to win
- **Good wins** when every killer is dead or banished.
- **Evil wins** when the number of living good characters is less than or equal to the number of living killers. NPCs count, ghosts don't.
- **Evil also wins** when the Jester is voted out.

## 4. How a round works
Each round has three phases. Abilities reset at the start of every round.

| Phase | Length | What happens |
| --- | --- | --- |
| **1. Wander** | 2–3 minutes, or until a body is found | Everyone is muted. Explore, collect coins, and shake hands. The killer acts. |
| **2. Ability Phase** | Up to 20 seconds; ends early once everyone has chosen | Characters with a "Handshake choose" ability pick their targets. Every human, including ghosts, picks one NPC to [befriend](#befriending-npcs). |
| **3. Dinner** | 2-3 minutes | Everyone meets at the dining table, talks, and votes. |

There is one voice channel and there are no private conversations.

## 5. Handshakes
Handshakes are the most important action in the game. Most information comes from them.

- **Tap:** you punch a character. It deals no damage, and it counts even if they don't punch back.
- **Handshake:** you tap each other, within 3 seconds.
- A handshake never reveals what it did. Many abilities are hidden inside them.
- Shaking hands with the same character again in a round doesn't count twice.
- NPCs return a tap after a short delay. NPCs may also initiate handshakes.

**Using a tap ability:** an ability that says "tap someone" must be armed first, so an ordinary handshake can't set it off. Every character carries the same item for arming, so holding it reveals nothing.

### Handshake cooldown
- After a handshake, both characters go on cooldown for 10 seconds **(default)**.
- While on cooldown, you can't start a tap, but you can still tap back someone who just tapped you.
- This applies to every mechanic that uses taps, including Slayer, Angel, the knife, and Poison Tap.
- A tap that nobody returns doesn't start the cooldown. **(default)**
- NPCs follow the same cooldown. **(default)**

### Handshake choose N
Some roles have "Handshake choose N":
1. During Wander, the game lists every living character you shook hands with this round. Ghosts never appear on it.
2. In the Ability Phase, you pick N names from that list.
3. Your ability applies only to the names you picked.

*Example: the Cleric has "Handshake choose 3". They pick three names and learn whether any of those three are evil.*

If your list has fewer than N names, you get no information that round.

### Befriending NPCs
A side mechanic that decides how NPCs vote.

- Each round, in the Ability Phase, every human picks **one** NPC they shook hands with this round and gains 1 trust with it.
- Ghosts and killers can befriend NPCs too.
- Trust lasts all game, even after you die.
- Each NPC follows the human who has the most trust with it, and gives that human its vote.
- To take an NPC from someone, you need more trust than they have. A tie changes nothing.
- If an NPC follows nobody and the top humans are tied, it follows nobody until someone pulls ahead.
- If an NPC dies, all trust with it is lost.
- Who each NPC follows can be seen at all times.
- Evil NPCs follow the same rules, so their votes don't give them away.

## 6. Coins and tasks
### Coins
Coins give everyone a small reason to move around the map. They stand in for tasks in the first test.

- Coins appear around the map during Wander.
- **MVP only:** every handshake gives each living human in it 1 coin, including repeat handshakes with the same character.
- Collecting 10 coins turns them into a **speed feather**. Using it gives you speed for 5 seconds, then it's gone.
- Coins and feathers carry over between rounds. **(default)**
- Killers can collect coins too, so not collecting them isn't suspicious. **(default)**
- Ghosts can't collect coins. **(default)**

### Tasks (Phase 3)
Tasks replace or join coins later. They put you at risk while you do them.

- A task covers your screen, so it's hard to see the killer coming.
- You can close a task at any time, but closing it early means starting it over.
- Each task takes about 10–20 seconds.
- Finishing tasks doesn't win the game. What it earns is undecided. One idea is that finishing 2 tasks in a round earns that round's befriend pick **(proposed)**.

## 7. Dinner and voting
1. Everyone is moved to their seat. Seats are set at the start of the game and never change.
2. Characters with information abilities get their results in the ability phase right before dinner.
3. Everyone eats and discusses.
4. Each human picks one character to vote for, or skips.
5. The votes are counted:
   - A living human's pick counts as 1 vote, plus 1 for each living NPC that follows them.
   - A ghost's pick counts only for the NPCs that follow them. Ghosts have no vote of their own.
   - An NPC that follows nobody doesn't vote.
6. The character with the most votes is banished. If there's a tie, or "skip" wins, nobody is banished.
7. The game never reveals whether a banished character was a killer. A banished killer becomes a ghost and can keep influencing the vote.

## 8. Roles
Every good character gets one role. Each role other than Innocent appears at most once.

| Role | When | Ability |
| --- | --- | --- |
| Innocent | – | None. |
| Recluse | Always | Thinks they're Innocent. Registers as evil if uncorrupted. |
| Slayer | Wander | Tap someone. If they're evil, they die; otherwise the Slayer dies. |
| Angel | Wander | Tap someone to protect them for the round. Can't protect the same character twice in a row. Fails silently if corrupted. |
| Jester | Dinner | If voted out, evil wins. |
| Cleric | Ability Phase | Handshake choose 3. Learns whether any of them are evil. |
| Housekeeper | Ability Phase | Handshake choose 2. Learns whether either of them used an ability this round. |
| Doctor | Ability Phase | Handshake choose 2. Learns whether either of them was corrupted this round. |
| Heir | After a banishment | Gains the ability of the last character voted out. If that character was evil, the Heir becomes an Innocent. |

**Details**
- **NPC roles:** passive roles like Recluse and Jester suit NPCs best. NPCs only get Innocent, Recluse, or Jester at first.
- **Recluse:** also registers as evil to the Slayer, so an uncorrupted Recluse dies to them.
- **Jester:** is good, and registers as good.
- **Angel:** protects against the killer only, not the Slayer or votes. Nobody is told that a kill was blocked.
- **Housekeeper:** "used an ability" means a Slayer or Angel tap, a Handshake choose, or anything the killer did other than an ordinary handshake. Handshake abilities only count if the right amount of handshakes is reached.
- **Heir:** starts using the new ability next round, and changes again after each banishment.
  - Becoming an Innocent looks the same whether the banished character was evil or an Innocent, so it doesn't prove they were a killer.

**Candidate roles (proposed):** Last Contact (learns whether a handshake partner was the last to shake hands with someone who died), Seamstress, Sensor, Flowergirl, yes/no Undertaker, Raven, Oracle, Lookout, Medium.

## 9. Death and ghosts
- A dead character leaves a body. Finding a body ends Wander.
- Everyone learns how each character died, so players can work out which alibis apply.
- Knife kills and Slayer kills show the same cause of death. Otherwise a killer couldn't bluff as the Slayer.
- A body is found when a living character comes within 4 blocks and presses the report button. Killers and NPCs can report too.
- Dead players become ghosts. They stay in the game and can still speak.
- Ghosts have no spectator powers. They walk through the world the same way they did as players.
- Ghosts lose their role's powers and can't use abilities.
- Ghosts are muted during Wander like everyone else.
- Ghosts can shake hands, and can befriend NPCs to gain votes.
- Ghosts can't be the target of any ability:
  - Their names don't appear in the Ability Phase.
  - If someone uses a tap ability on a ghost, they're told it failed. The ability isn't used up.
- Ghosts have no vote of their own, only the votes of NPCs that follow them.

## 10. Playing the killer
**Cooldown:** killers can't use any killer ability for the first 10 seconds of each Wander. There's no rule against reporting your own kill, because a very fast report is suspicious on its own.

**Kill limit:** one kill per round per killer, shared across all methods. This keeps the focus on information. Switching to kill cooldowns is a possible future change **(proposed)**.

| Method | How it works |
| --- | --- |
| **Knife** | Always available. Kills in one hit. The knife is never shown, so the kill looks like an ordinary tap and the killer can claim to be the Slayer. |
| **Poison Tap** | Delivered through a tap, so the victim doesn't have to tap back. The victim dies 20–30 seconds later, or 10 seconds before Wander ends, whichever comes first. The victim isn't told they're poisoned until they die, and nothing about the tap looks or sounds different. |
| **Death Aura** | A random character within 5 blocks dies. |
| **Mimic** | Your skin matches the skin / head of another player. This lasts for 10-20 seconds. |

### Disguise
The disguise is a separate item from the knife, so the killer chooses whether to use it for each kill.

- Using it hides who the killer is for up to 10 seconds. Anyone who sees them, including a victim, sees a disguised figure but not which character it is.
- The killer can strike while disguised.
- It can be taken off early. Either way, it then can't be used again for 30 seconds.
- It still works after the round's kill, but the killer can't kill again.
- Striking without it lets the killer claim to be the Slayer. Striking with it doesn't, because the Slayer has no disguise.

### Kill timing
- If wander ends before a poison tap kills its victim, the poison fails silently, and the victim survives.
- Someone who dies during Wander doesn't get an Ability Phase choice.

### NPC killer
- Has access to the same kills as the player.

## 11. Corruption: when information is wrong
A corrupted character's ability doesn't work properly, and they aren't told.

- **Drunk** is a condition, not a role, and is the only cause of corruption. At the start of each Wander, the game secretly makes one random living good character with an ability Drunk.
  - The Recluse counts as having an ability. Innocents, the Jester, and an Heir who hasn't gained an ability don't. **(default)**
  - If no such character is alive, nobody is Drunk that round. **(default)**
- **Duration:** one round, until the end of dinner. Then a new character is picked.
- **Effects:** information roles get the **opposite** yes/no answer. Active abilities silently fail, except the Slayer's.
- A corrupted Slayer's tap always kills the Slayer.
- A corrupted Recluse registers as good.
- Killers can't choose who is corrupted.

## 12. Clues from the mansion (Proposed but not within scope)
Still being designed, and not in the first version:
- A map device, such as room occupancy counts or a snapshot at each death
- Physical traces, such as particles trailing players from certain rooms
- Player-built redstone surveillance
- Examining bodies
- Information based on dinner seating

---

# Part 2: Implementation

## 13. Constraints
- Minecraft Java 26.3 datapack and resource pack, namespace `myst`.
- **Bedrock players through Geyser must be able to play.** Test every feature on a phone before building on it.
- Voice happens outside the datapack. The game shows when to mute, and players mute themselves. **(default)**

## 14. Game states

```
LOBBY -> SETUP -> WANDER -> ABILITY -> DINNER -> WANDER (next round)
                     \          \          \
                      +----------+----------+--> END
```

| State | On enter | Leaves when |
| --- | --- | --- |
| LOBBY | Reset everything | An admin starts the game |
| SETUP | Spawn NPCs, assign seats, killer, and roles, then tell each player their role | Finished |
| WANDER | Reset round data, make one random good character with an ability Drunk, start the timer | The timer ends or a body is found |
| ABILITY | Resolve pending kills, close any open screens, open choice screens | Everyone has chosen or 20 seconds pass, and results have been shown |
| DINNER | Move everyone to their seats | Votes are counted |
| END | Announce the winner and reveal all roles | An admin resets the game |

Check the win conditions after every death and banishment.

**Avoid leaking roles in the Ability Phase:** every human befriends an NPC here, so everyone gets a choice screen. Roles without a Handshake choose should still get a dummy ability choice, or how long people take would give roles away. **(default)**

## 15. Order of resolution
At the end of Wander:
1. Resolve pending Poison Taps, checking Angel protection.
2. Collect Handshake choose picks. Unfinished picks count as no choice.
3. Record who used an ability, including this phase's picks.
4. Work out each information role's true answer.
5. Flip the answer if that character is corrupted.
6. Add trust from befriending, then update who each NPC follows.
7. Show the results, then start dinner.

## 16. Data to track

| Per character | Per round | Per game |
| --- | --- | --- |
| ID, player or NPC, alive | State and time left | Killers |
| Real role and shown role | Handshake pairs | Seats |
| Corrupted | Taps, with time and target | Last banished character |
| Protected, and last character protected | Kill used | Round number |
| Used an ability | Pending Poison Tap and time left | Settings |
| Ability armed, handshake cooldown left | | |
| Choices, vote | Bodies, with cause of death | |
| Coins, feathers | Befriend picks | Trust between each human and NPC |
| | | Who each NPC follows |

Shown role differs from real role for the Recluse, who sees "Innocent".

**Settings to keep easy to change:** phase lengths, handshake window, handshake cooldown, coins per handshake, chance of a second killer, killer cooldown at the start of Wander, coins per feather, feather length, disguise length and cooldown, Mimic length, Poison Tap delay, aura radius, body discovery range, and number of NPCs.

## 17. Technical notes
- **Handshakes:** detect real punches with advancements, and use Resistance and knockback resistance so they do nothing. Interaction entities can't be used this way, because commands can't make anything ride a player. An untested draft is on the `dev` branch.
- **NPCs:** mannequins that move along a waypoint graph with simple hard-coded behavior.
- **NPC skins:** the mannequin `profile` can point to a resource pack texture. Bedrock players through Geyser probably won't see those; skins hosted on Mojang's servers are more likely to work.
- **Disguise:** a datapack can't change a player's skin. Make the killer invisible without particles, dress them in a costume and mask, and hide their name tag. Turn off the locator bar.
- **Mimic:** make the killer invisible and keep a mannequin with the copied player's `profile` on top of them. Untested, especially its smoothness and how it looks on Bedrock.
- **Chest tasks:** check where items end up, not clicks, because tapping an item on Bedrock touch controls may only select it. Datapacks can't stop a chest from being closed.
- **Dialog tasks and choice screens:** Geyser rebuilds dialogs as plain Bedrock menus without columns, widths, or item icons, so everything must work with text and buttons alone.
- **Test early on Bedrock:** punch detection, Mimic, and particles shown to specific players.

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

**It worked if** players talk about handshakes at dinner without being prompted, and choose whose hand to shake for a reason. If not, fix handshakes before starting Phase 2, because most of it is built on them.

**Also take notes on** phase lengths and how many rounds a game lasts, but don't tune them yet.

**Expected to be weak**
- **NPCs aren't real suspects.** The killer is always human, so banishing an NPC is pointless. A Cleric can also pick two NPCs and one human to learn almost exactly about that human.
- **The Cleric is too trustworthy**, because nobody is Drunk yet. Only the Recluse can mislead them.
- **The killer targets humans first**, because evil wins once every good human is dead and NPCs don't vote.
- **Ghosts get bored**, because they can only walk and talk.
- **Innocents have little to do**, especially in the Ability Phase.
- **The Slayer bluff is weak.** With one killer, a real Slayer hit on the killer ends the game, so a bluffing killer can only claim that their victim was the Recluse.
- **Coins are a weak motivator.** They're only there to get people moving and shaking hands. Two players could also farm coins by shaking hands with each other over and over.

**Included as written**
- Taps and handshakes, including the cooldown and Handshake choose
- Wander, Ability Phase, and Dinner
- One killer with the hidden knife and Poison Tap, the 10-second cooldown, and one kill per round shared between them
- Roles: one Cleric, one Slayer, one Recluse, and everyone else is Innocent
  - The Cleric and Slayer are always human. The Recluse can be a human or an NPC, so someone told they're Innocent can't work out that they're the Recluse. **(default)**
- Bodies, reporting, and cause of death
- Coins and speed feathers, with 1 coin for every handshake
- Starting and resetting the game with admin commands

**Simplified for now**

| Full game | MVP substitute |
| --- | --- |
| NPCs walk around and act like players | NPCs stand still and move to a new spot each round. They tap back, and can be killed and banished. |
| NPCs have roles, report bodies, and can be killers | NPCs are always Innocent or the Recluse, and never report. The killer is always human. |
| Humans befriend NPCs to win their votes | NPCs don't vote. Each living human has one vote. |
| Ghosts vote through NPCs | Ghosts can walk around and talk, but can't vote. |
| Evil wins when living good characters are no more than living killers | The same, and evil also wins if every good human is dead, because nobody would be left to vote. |
| The Ability Phase ends early once everyone has chosen | It always lasts the full time, so it can't reveal who has an ability. |
| Seats around the dinner table | Everyone is moved to a set seat, but can walk around. |

**Left out:** corruption, Death Aura, Mimic, disguise, a second killer, other roles, befriending, and tasks.

**Build order**
1. Tap and handshake detection, with the cooldown
2. Phases, timers, and moving everyone to dinner
3. Killer, knife, Poison Tap, bodies, reporting, and ghosts
4. Voting, banishing, and winning
5. Standing NPCs
6. Cleric, Slayer, and Recluse
7. Coins and feathers

**Done when** 4–6 people, including one on a phone, can play a full game from start to finish without an admin fixing anything.

### Phase 2: Full core game
**Goal:** find out whether doubt and strategy make the game deeper without making it confusing.

**What we're testing**
- **Doubt:** does Drunk make people question information in a fun way, or stop trusting all of it?
- **Befriending:** is choosing an NPC each round an interesting decision, or a chore?
- **Ghosts:** do they stay involved by winning NPC votes, without becoming too powerful?
- **Killer choices:** do killers use a mix of open strikes, disguised strikes, and Poison Tap, or is one always best?
- **Two killers:** does not knowing the number make bluffs and banishments more interesting? Do two killers win too quickly?
- **Learning the game:** can a new player follow it after one game?

**Expected to be weak**
- **NPCs still aren't real suspects**, because NPC killers come in Phase 3.
- **NPCs move and act like robots**, so they're easy to tell apart from people.
- **Balance is rough.** Role strength, the number of NPCs, and cooldowns will all need tuning.
- **The Jester may make people afraid to vote.**
- **Coins are still a weak reason to explore**, until tasks arrive.

**Included**
- NPCs that walk around, report bodies, and have passive roles
- Befriending, NPC votes, and ghosts voting through NPCs. This replaces the MVP rule where evil wins once every good human is dead.
- Corruption (Drunk)
- The disguise
- Angel, Jester, Housekeeper, Doctor, and Heir
- A secret chance of a second human killer
- The Ability Phase ending early, with dummy choices to hide roles

**Done when** every rule in Part 1 works except those listed in Phase 3.

### Phase 3: Expansion
**Goal:** make NPCs true suspects and give the game variety, so it stays fun over many games.

**What we're testing**
- **NPC killers:** is it fun and fair to be killed by an NPC that can't be questioned at dinner?
- **Mimic:** does it make alibis less certain, or make sightings worthless?
- **Tasks:** do they create real risk, and is their reward worth it?
- **Replay value:** do games still feel different after five or more?

**Expected to be weak**
- **NPC killers are predictable**, because they follow simple rules.
- **Mimic may look laggy or wrong**, especially on phones.
- **New roles need several rounds of balancing.**
- **There may be too much going on at once.** Be ready to cut features that don't earn their place.

**Included**
- NPC killers
- Mimic and Death Aura
- Tasks
- Clues from the mansion
- Candidate roles
- Custom NPC skins and other polish

**Done when** each feature has been playtested, and either kept or cut.

## 19. Difficulty presets (after Phase 3)
**Don't build these until Phase 3 is finished.** They assume every feature already works, and may change after playtesting. They're separate from the development phases: phases decide what to build first, and presets decide what to teach first.

An admin picks a preset when starting a game. Each one adds to the last.

| | Beginner | Intermediate | Expert |
| --- | --- | --- | --- |
| **Big idea** | Shake hands, gather clues, find the killer | Information can be wrong, and votes can be won | Nothing is certain |
| **Killers** | Exactly one, human or NPC, and everyone knows it's one | Same as Beginner | One or two, and good characters aren't told how many |
| **Killer tools** | Knife | + Disguise, Poison Tap | + Mimic, Death Aura |
| **Roles** | Innocent, Cleric, Angel, Slayer | + Recluse, Housekeeper | + Jester, Doctor, Heir |
| **Corruption** | None | Drunk | Drunk |
| **NPC votes** | None | Befriending | Befriending |
| **Other** | Coins, tasks | + Mansion clues | – |

- In Beginner, ghosts can talk but can't vote, because their votes come from befriending.
- **When to move up:** try Intermediate once players stop asking what their role does. Try Expert once they lie about their roles confidently.

# Open questions
None of these block the MVP.

- Are seats assigned at random or picked by players?
- What other rewards would encourage shaking many hands?
- How often should a killer be an NPC, and how often should there be two killers?
- Which mansion clues get built?
- What do tasks earn, once they're added?

# Old Mechanics
Not part of the current game. Kept for reference only: **don't implement or suggest these** unless the user asks to bring one back.

## Food, hunger, and sleep
- **Poisoned food:** the killer interacted with food, and the next person to eat it was poisoned (in one version, killed).
- **Hunger:** players who didn't eat became hungry. Their information was wrong and they could only interact with food. A later version had food reset abilities instead.
- **Sleep** mechanics.
- **Permanent Drunk:** one person started drunk, and their information was wrong for the whole game.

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

## Handshake bonuses
- A short speed boost after each handshake.
- **Social bonus:** shaking hands with 3 or more unique characters made an NPC vote with you, giving you two votes. NPCs prioritized the highest handshake count.

## NPC information
- NPCs automatically announced what they learned.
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

## Early tool ideas
- Good: punch to protect, learn someone's alignment, learn someone's role.
- Evil: learn someone's role.
- Neutral: view how many people are in each room (now part of the map device idea).

## Earlier dinner and info rules
- Eating was required to vote.
- Each player secretly controlled one NPC's vote.
- Ghosts got only one vote for the rest of the game.
- NPCs voted by copying a random player, favoring players with more unique handshakes that round. Befriending replaced this.
- Cleric, Housekeeper, and Doctor learned about everyone they shook hands with that round, with a minimum of two handshakes (possibly three for the Cleric). Handshake choose replaced this.

## Knife disguise
- Holding the knife automatically disguised the killer for up to 10 seconds, and the knife was visible. The disguise is now a separate item, and the knife is never shown.

## Task win
- Good won if all tasks were finished. Each player had 6 tasks for the whole game, and ghosts kept doing theirs. Dropped because good could win by skipping every vote and doing tasks.
- Killers couldn't do tasks, but could fake them by standing still.
