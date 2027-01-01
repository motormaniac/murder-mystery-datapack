# Called after each roll. Puts the powerup in hider B's hand, since only real players can be given items. Takes the item.
$item replace entity @e[tag=ftest.b] weapon.mainhand with $(item) 1
