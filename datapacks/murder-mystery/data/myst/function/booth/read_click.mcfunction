# Called as a click box that was just punched or right-clicked. Remembers which choice or button it covers, and forgets the click.
scoreboard players operation .slot myst = @s myst.booth_slot
data remove entity @s attack
data remove entity @s interaction
