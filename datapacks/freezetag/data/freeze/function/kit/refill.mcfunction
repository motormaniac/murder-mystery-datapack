# Called as a player in the game. Fills up the blocks in their hands, which are the only ones they can use.
# Also refills wool picked up from broken blocks. It becomes a kit item, so stopping takes it away.
execute if items entity @s weapon.mainhand minecraft:white_wool[minecraft:count~{max:63}] run item replace entity @s weapon.mainhand with minecraft:white_wool[minecraft:custom_data={freeze:{kit:1b}}] 64
execute if items entity @s weapon.offhand minecraft:white_wool[minecraft:count~{max:63}] run item replace entity @s weapon.offhand with minecraft:white_wool[minecraft:custom_data={freeze:{kit:1b}}] 64
