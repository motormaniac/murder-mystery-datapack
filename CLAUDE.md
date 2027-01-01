# Murder Mystery Datapack

## Implementation notes

### Naming scoreboards and tags
- **Scoreboards that track a variable across multiple entities:** name the objective `myst.{name}`, such as `myst.color`.
- **Tags:** `myst.{tag_name}`, such as `myst.clicker`.
- **Local variables**, used once within a function and never again: use the shared dummy objective `myst` with the fake player `.{variable_name}`. Don't create an objective for them.

```mcfunction
# Tracked per entity
scoreboard players set @s myst.color 0

# Local variable
execute store result score .count myst if items block ~ ~ ~ container.* *
execute if score .count myst matches 27 run say full
```

### Constants
Put every tunable number, such as a cooldown, distance, delay or threshold, in `myst.global` as `.{name}`, not `#{name}`, because names starting with `#` are hidden from the sidebar. Set it in `load` with a comment giving its meaning and unit, and never write it inside another function. If a command can't read a score, pass the number in with a macro.

Numbers fixed by Minecraft, such as `HurtTime:10s`, can stay where they're used.

### Function headers
Start every `.mcfunction` file with a comment explaining, at a high level, what entity or thing calls it and where. Don't name the file it's called from.

```mcfunction
# Called as the color station's marker, at the center of its chest, every tick.
```

### Subsystems
Every subsystem, such as booths or kills, must be testable without the others being finished.
- Subsystems only reach each other through the character interface and saved data, never another subsystem's internal functions. See `docs/specs/first-draft.md`.
- Anything a subsystem needs from another must be possible to fake with a command, tag or score.
- Each one has its own GameTest tests. If it has to be judged in game, it also has a `test/{subsystem}/start` and `stop` that fake what it needs and run the real code.
- Real code never calls anything in `test/`.

## Testing
- Don't test entity interactions, such as players punching each other, on a server. The user tests these manually, so say what needs to be checked in game.
- For automated tests, such as load errors, scoreboard values and tag logic, only use Minecraft's GameTest runner. Don't start a normal server unless the user asks.
- Run every test with `SERVER_JAR=<path to the 26.3 server.jar> tests/run.sh`, or add `murder-mystery` or `freezetag` to only test that datapack. The tests are in `tests/pack` and `tests/freezetag-pack`, and report with `say PASS` or `say FAIL`. Mannequins stand in for players.
- The script runs this with Java 25: `java -DbundlerMainClass=net.minecraft.gametest.Main -jar server.jar --packs <folder of packs> --universe <temp folder> --tests <test id>`. Loading errors show up in its output, even if the tests pass.
