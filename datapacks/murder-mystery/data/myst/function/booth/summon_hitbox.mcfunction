# Called where the player stands in their booth. Takes where a click box goes and its size, in blocks.
$summon minecraft:interaction ~$(x) ~$(y) ~$(z) {Tags:["myst.booth_part","myst.new","myst.new_hitbox","myst.booth_hitbox"],width:$(width),height:$(height),response:true}
scoreboard players operation @e[tag=myst.new_hitbox] myst.booth_slot = .slot myst
tag @e[tag=myst.new_hitbox] remove myst.new_hitbox
