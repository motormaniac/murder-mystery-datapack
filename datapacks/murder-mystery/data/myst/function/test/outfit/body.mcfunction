# Called by a player wearing a test outfit. Leaves a sleeping body in the same outfit where they stand.
summon minecraft:mannequin ~ ~ ~ {Tags:["myst.test_body","myst.new"],pose:"sleeping",immovable:true,Invulnerable:true,hide_description:true}
effect give @e[type=minecraft:mannequin,tag=myst.new] minecraft:invisibility infinite 0 true
item replace entity @e[type=minecraft:mannequin,tag=myst.new] armor.head from entity @s armor.head
item replace entity @e[type=minecraft:mannequin,tag=myst.new] armor.chest from entity @s armor.chest
item replace entity @e[type=minecraft:mannequin,tag=myst.new] armor.legs from entity @s armor.legs
item replace entity @e[type=minecraft:mannequin,tag=myst.new] armor.feet from entity @s armor.feet
tag @e[type=minecraft:mannequin,tag=myst.new] remove myst.new
