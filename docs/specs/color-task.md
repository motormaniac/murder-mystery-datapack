# Color task

A stub task for testing chest UIs. A placed chest has one concrete button in the middle slot, and clicking it cycles red, yellow, lime, then red again.

Status: implemented in the datapack. The code below was tested on a headless 26.3 server, but not with a real player.

## Plan
Datapacks can't detect clicks in a chest UI directly. Instead, every tick checks whether the button is still in the middle slot (`container.13`). If it's gone, someone clicked it, so the station cleans up, moves to the next color and puts the button back.

- **Station:** a chest with an invisible marker on it. The marker's `myst.color` score holds the color: 0 red, 1 yellow, 2 lime.
- **UI:** the button is in slot 13, and glass panes fill the other 26 slots so players can't shift-click items in.
- **Item data:** every UI item has `custom_data={myst_ui:{ui:1b}}`, and the button also has `button:1b`. Cleanup only matches this data, so it never deletes real items.
- **Shared color:** everyone at a station sees and changes the same button.

### What happens on a click
1. `station_tick` sees that the button is missing.
2. `click` finds the player who has it on their cursor, in their inventory, or threw it. Task completion can hook in here later.
3. The score goes up by 1 and wraps at 3.
4. `refund` drops any real items in the chest on top of it, such as an item swapped in with a number key.
5. `draw` rebuilds the UI from the score.
6. `tick` removes the taken button from players and the ground.

If a pane is taken instead, only steps 4-6 happen, so the color stays the same.

## Implementation
All paths are under `datapacks/murder-mystery/data/`.

### Setup

#### `minecraft/tags/function/load.json`
Runs on `/reload` and server start.

```json
{ "values": ["myst:load"] }
```

#### `minecraft/tags/function/tick.json`
Runs every tick.

```json
{ "values": ["myst:tick"] }
```

#### `myst/function/load.mcfunction`
Creates `myst` for local variables and `myst.color` for each station's color.

```mcfunction
# Called by the server when the datapack loads.
scoreboard objectives add myst dummy
scoreboard objectives add myst.color dummy
```

#### `myst/function/tick.mcfunction`
Updates each station, then removes stray UI items.

```mcfunction
# Called by the server every tick.
execute as @e[type=minecraft:marker,tag=myst.color_station] at @s run function myst:task/color/station_tick

# Sweep taken UI items. Must run after every station has looked for its clicker.
clear @a *[custom_data~{myst_ui:{ui:1b}}]
execute as @e[type=minecraft:item] if items entity @s contents *[custom_data~{myst_ui:{ui:1b}}] run kill @s
```

### Creating and removing stations

#### `myst/function/task/color/create.mcfunction`
Places a station where you stand.

```mcfunction
# Called by a player or command block, at the block where the chest should go.

# Only build in an empty spot, so no existing block or chest is overwritten.
execute unless block ~ ~ ~ #minecraft:replaceable run return fail
setblock ~ ~ ~ minecraft:chest{CustomName:"Color Task"}
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function myst:task/color/init
```

#### `myst/function/task/color/init.mcfunction`
Sets up the new marker.

```mcfunction
# Called as a newly placed color station's marker, at the center of its chest.
tag @s add myst.color_station
scoreboard players set @s myst.color 0
function myst:task/color/draw
```

#### `myst/function/task/color/remove.mcfunction`
Removes the nearest station within 8 blocks.

```mcfunction
# Called by a player or command block, within 8 blocks of the color station to remove.
execute as @n[type=minecraft:marker,tag=myst.color_station,distance=..8] at @s run function myst:task/color/remove_this
```

#### `myst/function/task/color/remove_this.mcfunction`
Returns real items, then deletes the chest and marker.

```mcfunction
# Called as the color station's marker, at the center of its chest, when the station is being removed.
function myst:task/color/refund
data remove block ~ ~ ~ Items
setblock ~ ~ ~ minecraft:air
kill @s
```

### Clicks and drawing

#### `myst/function/task/color/station_tick.mcfunction`
Runs as and at each marker. If the chest was broken, it removes the marker.

```mcfunction
# Called as the color station's marker, at the center of its chest, every tick.
execute unless loaded ~ ~ ~ run return 0
execute unless block ~ ~ ~ minecraft:chest run return run kill @s

# Button missing: it was clicked.
execute unless items block ~ ~ ~ container.13 *[custom_data~{myst_ui:{button:1b}}] run return run function myst:task/color/click

# A pane is missing: repair without changing the color.
execute store result score .count myst if items block ~ ~ ~ container.* *[custom_data~{myst_ui:{ui:1b}}]
execute unless score .count myst matches 27 run function myst:task/color/repair
```

#### `myst/function/task/color/click.mcfunction`
Finds the player and advances the color.

```mcfunction
# Called as the color station's marker, at the center of its chest, when a player takes the button.

# Find who took the button: cursor, inventory, offhand, or thrown.
execute as @a[distance=..8] if items entity @s player.cursor *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @a[distance=..8] if items entity @s container.* *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @a[distance=..8] if items entity @s weapon.offhand *[custom_data~{myst_ui:{button:1b}}] run tag @s add myst.clicker
execute as @e[type=minecraft:item,distance=..8] if items entity @s contents *[custom_data~{myst_ui:{button:1b}}] on origin run tag @s add myst.clicker

# Later tasks can hook completion in here.
execute as @p[tag=myst.clicker] at @s run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.5 1
tag @a remove myst.clicker

scoreboard players add @s myst.color 1
execute if score @s myst.color matches 3.. run scoreboard players set @s myst.color 0
function myst:task/color/repair
```

#### `myst/function/task/color/repair.mcfunction`
Always refunds before drawing, because drawing overwrites every slot.

```mcfunction
# Called as the color station's marker, at the center of its chest, when the chest's items need to be reset.
function myst:task/color/refund
function myst:task/color/draw
```

#### `myst/function/task/color/refund.mcfunction`
Finds real items in the chest.

```mcfunction
# Called as the color station's marker, at the center of its chest, before its items are cleared.

# Copy the chest, drop our own UI items from the copy, and return the rest.
data modify storage myst:color items set value []
data modify storage myst:color items set from block ~ ~ ~ Items
data remove storage myst:color items[{components:{"minecraft:custom_data":{myst_ui:{ui:1b}}}}]
execute if data storage myst:color items[0] run function myst:task/color/refund_next
```

#### `myst/function/task/color/refund_next.mcfunction`
Drops one item, then repeats until none are left.

```mcfunction
# Called as the color station's marker, at the center of its chest, once for each real item to give back.
summon minecraft:item ~ ~1 ~ {Tags:["myst.refund"],Item:{id:"minecraft:stone",count:1}}
data modify entity @n[type=minecraft:item,tag=myst.refund] Item set from storage myst:color items[0]
tag @e[type=minecraft:item,tag=myst.refund] remove myst.refund
data remove storage myst:color items[0]
execute if data storage myst:color items[0] run function myst:task/color/refund_next
```

#### `myst/function/task/color/draw.mcfunction`
Rebuilds the UI from the score. In 26.3, `item replace` with `container.*` only fills one slot, so the panes need `item fill`.

```mcfunction
# Called as the color station's marker, at the center of its chest, when its buttons and panes need to be placed.
item fill block ~ ~ ~ container.* with minecraft:gray_stained_glass_pane[custom_data={myst_ui:{ui:1b}},tooltip_display={hide_tooltip:true}]
execute if score @s myst.color matches 0 run item replace block ~ ~ ~ container.13 with minecraft:red_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Red",max_stack_size=1]
execute if score @s myst.color matches 1 run item replace block ~ ~ ~ container.13 with minecraft:yellow_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Yellow",max_stack_size=1]
execute if score @s myst.color matches 2 run item replace block ~ ~ ~ container.13 with minecraft:lime_concrete[custom_data={myst_ui:{ui:1b,button:1b}},item_name="Lime",max_stack_size=1]
```

## Testing
### Already tested
These passed on the headless server, with commands standing in for clicks:
- The colors cycle red, yellow, lime, red.
- Real items in the button slot and in a pane slot are returned with their data and count intact.
- A missing pane is replaced without changing the color.
- Removing a station returns real items and leaves no marker or UI items.
- Breaking the chest removes the marker and the dropped panes.

### Still to test in game
1. Create a world in the Murder Mystery profile and run `link.bat "World Name"`.
2. Run `/reload`, then `/function myst:task/color/create`.
3. Click the button and check that nothing stays on your cursor, the click sound plays, and the color changes once per click. Expect up to a tick of delay.
4. Repeat with right-click, shift-click, double-click, number keys, offhand swap and Q.
5. Click the button while holding an item, and check that you get the item back.
6. Close the chest right after clicking.
7. Try two players at one chest.
8. Run `/function myst:task/color/remove`.

## Limitations
- If two nearby stations are clicked in the same tick, `click` may pick the wrong player.
- Real tasks will probably need separate progress for each player. That likely means a hidden chest minecart per player, which needs new code for opening and positioning.
