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

## Testing
- Don't test entity interactions, such as players punching each other, on a server. The user tests these manually, so say what needs to be checked in game.
- For automated tests, such as load errors, scoreboard values and tag logic, only use Minecraft's GameTest runner. Don't start a normal server unless the user asks.
- Run it with Java 25: `java -DbundlerMainClass=net.minecraft.gametest.Main -jar server.jar --packs <folder of packs> --universe <temp folder> --tests <test id>`. Loading errors show up in its output, even if the tests pass.
