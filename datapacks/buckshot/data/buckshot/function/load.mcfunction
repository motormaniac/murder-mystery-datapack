# Called by the server when the datapack loads.
## Local variables.
scoreboard objectives add buckshot dummy
## Constants, set below.
scoreboard objectives add buckshot.global dummy
## Options the host can change. Kept when the datapack reloads.
scoreboard objectives add buckshot.setting dummy
## The state of the current game. .playing is 1 during a game. .wait is the ticks until the next step, or 0 while waiting for a click.
scoreboard objectives add buckshot.game dummy
scoreboard players add .playing buckshot.game 0
scoreboard players add .wait buckshot.game 0
scoreboard players add .build buckshot.game 0
scoreboard players add .last_sitter buckshot.game 0

# Seats
## Which seat (1 to 4, clockwise) a player, item or button belongs to.
scoreboard objectives add buckshot.seat dummy
## Unique number for each time someone sits down. The player and their seat share it, so a player who was offline can tell if they lost their seat.
scoreboard objectives add buckshot.sitter dummy
## Which table something was built with, so leftovers of an old table can be removed.
scoreboard objectives add buckshot.build dummy
## Charges left. 0 means the next hit kills, and -1 means dead.
scoreboard objectives add buckshot.charges dummy
## 1 if this seat's next turn is skipped.
scoreboard objectives add buckshot.skip dummy
## Rounds won this game.
scoreboard objectives add buckshot.wins dummy
## Game time when a seat's next click counts.
scoreboard objectives add buckshot.click_ready dummy
## Ticks a seat's player has been offline, and ticks a player has been sneaking.
scoreboard objectives add buckshot.gone dummy
scoreboard objectives add buckshot.sneak dummy

# Items and buttons
## Seat times 10, plus the slot from 1 to 8. Shared by an item and its label.
scoreboard objectives add buckshot.code dummy
## Which item it is, from 1 to 11. See the list below.
scoreboard objectives add buckshot.type dummy
## What a button does, and the seat or item code it does it to.
scoreboard objectives add buckshot.action dummy
scoreboard objectives add buckshot.target dummy

# Constants
## Charges each player starts with, and items dealt per load, in rounds 1, 2 and 3. Tiebreaker rounds use round 3's.
scoreboard players set .charges_1 buckshot.global 1
scoreboard players set .charges_2 buckshot.global 3
scoreboard players set .charges_3 buckshot.global 4
scoreboard players set .items_1 buckshot.global 0
scoreboard players set .items_2 buckshot.global 2
scoreboard players set .items_3 buckshot.global 4
## Fewest and most shells in a load.
scoreboard players set .shells_min buckshot.global 2
scoreboard players set .shells_max buckshot.global 8
## Chance that Expired Medicine works, in percent, and how many charges it gives.
scoreboard players set .medicine_chance buckshot.global 50
scoreboard players set .medicine_heal buckshot.global 2
## Ticks to choose what to steal with Adrenaline.
scoreboard players set .steal_time buckshot.global 200
## Ticks to show the round number, show the shells, and load them.
scoreboard players set .round_delay buckshot.global 60
scoreboard players set .show_delay buckshot.global 100
scoreboard players set .load_delay buckshot.global 30
## Ticks between turns, after using an item, while aiming, and after a shot.
scoreboard players set .turn_delay buckshot.global 20
scoreboard players set .item_delay buckshot.global 25
scoreboard players set .aim_delay buckshot.global 35
scoreboard players set .shot_delay buckshot.global 40
## Ticks to celebrate the winner of a round or game.
scoreboard players set .win_delay buckshot.global 100
## Ticks between clicks. Holding right click clicks every 4 ticks, and only the first one should count.
scoreboard players set .click_gap buckshot.global 5
## Ticks of sneaking to leave the table.
scoreboard players set .sneak_time buckshot.global 40
## Ticks a player can be offline before they lose their seat.
scoreboard players set .gone_time buckshot.global 600
## How far a player can move from their seat before being pulled back, in tenths of a block.
scoreboard players set .leash buckshot.global 3
## How far to look for an item to describe, in tenths of a block.
scoreboard players set .aim_steps buckshot.global 30

# Options. 1 allows an item, and 0 removes it. .charges, .items, .shells_min and .shells_max replace the normal numbers, unless they're -1.
execute unless score .charges buckshot.setting matches -1.. run scoreboard players set .charges buckshot.setting -1
execute unless score .items buckshot.setting matches -1.. run scoreboard players set .items buckshot.setting -1
execute unless score .shells_min buckshot.setting matches -1.. run scoreboard players set .shells_min buckshot.setting -1
execute unless score .shells_max buckshot.setting matches -1.. run scoreboard players set .shells_max buckshot.setting -1
execute unless score .glass buckshot.setting matches 0.. run scoreboard players set .glass buckshot.setting 1
execute unless score .beer buckshot.setting matches 0.. run scoreboard players set .beer buckshot.setting 1
execute unless score .cigarettes buckshot.setting matches 0.. run scoreboard players set .cigarettes buckshot.setting 1
execute unless score .saw buckshot.setting matches 0.. run scoreboard players set .saw buckshot.setting 1
execute unless score .handcuffs buckshot.setting matches 0.. run scoreboard players set .handcuffs buckshot.setting 1
execute unless score .phone buckshot.setting matches 0.. run scoreboard players set .phone buckshot.setting 1
execute unless score .inverter buckshot.setting matches 0.. run scoreboard players set .inverter buckshot.setting 1
execute unless score .adrenaline buckshot.setting matches 0.. run scoreboard players set .adrenaline buckshot.setting 1
execute unless score .medicine buckshot.setting matches 0.. run scoreboard players set .medicine buckshot.setting 1
execute unless score .jammer buckshot.setting matches 0.. run scoreboard players set .jammer buckshot.setting 1
execute unless score .remote buckshot.setting matches 0.. run scoreboard players set .remote buckshot.setting 1

# What each item looks like. The position in the list is its type, and 0 isn't used.
data modify storage buckshot:const items set value [\
{id:"stone",name:"Nothing",help:""},\
{id:"spyglass",name:"Magnifying Glass",help:"See the current shell"},\
{id:"honey_bottle",name:"Beer",help:"Eject the current shell"},\
{id:"candle",name:"Cigarettes",help:"Gain 1 charge"},\
{id:"shears",name:"Hand Saw",help:"The current shell deals 2 damage if it's live"},\
{id:"iron_chain",name:"Handcuffs",help:"Someone skips their next turn"},\
{id:"recovery_compass",name:"Burner Phone",help:"Learn what a random later shell is"},\
{id:"comparator",name:"Inverter",help:"Swap the current shell between live and blank"},\
{id:"lightning_rod",name:"Adrenaline",help:"Steal an item and use it right away"},\
{id:"pumpkin_seeds",name:"Expired Medicine",help:"Gain 2 charges, or lose 1"},\
{id:"redstone_torch",name:"Jammer",help:"Someone skips their next turn"},\
{id:"repeater",name:"Remote",help:"Reverse the turn order"}]
data modify storage buckshot:const bolts set value ["0","⚡","⚡⚡","⚡⚡⚡","⚡⚡⚡⚡","⚡⚡⚡⚡⚡","⚡⚡⚡⚡⚡⚡","⚡⚡⚡⚡⚡⚡⚡","⚡⚡⚡⚡⚡⚡⚡⚡"]
