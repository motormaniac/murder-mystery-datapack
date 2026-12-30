# Called as a character being dressed. Takes the armor color as a number.
# Binding stops players from taking the armor off.
$item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=$(color),enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,unbreakable={}]
$item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=$(color),enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,unbreakable={}]
$item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=$(color),enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,unbreakable={}]
$item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=$(color),enchantments={"minecraft:binding_curse":1},enchantment_glint_override=false,unbreakable={}]
