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

### Function headers
Start every `.mcfunction` file with a comment explaining, at a high level, what entity or thing calls it and where. Don't name the file it's called from.

```mcfunction
# Called as the color station's marker, at the center of its chest, every tick.
```

## Testing
- Don't test entity interactions, such as players punching each other, on a server. The user tests these manually, so say what needs to be checked in game.
- Running a local Java server is fine for testing scoreboard values and tag logic.
