# Called to click seat 1's Start button. The clicking player's UUID is in storage.
data modify storage btest:t click set value {timestamp:1L}
data modify storage btest:t click.player set from storage btest:t uuid
data modify entity @e[tag=buckshot.box,scores={buckshot.seat=1,buckshot.action=3},limit=1] attack set from storage btest:t click
