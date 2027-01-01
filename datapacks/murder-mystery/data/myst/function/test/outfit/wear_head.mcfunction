# Called as a character in the head test. Takes the head's texture value, which is an encoded link to a skin on Mojang's servers.
# Binding stops players from taking the head off.
$item replace entity @s armor.head with minecraft:player_head[profile={properties:[{name:"textures",value:"$(texture)"}]},enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false]
