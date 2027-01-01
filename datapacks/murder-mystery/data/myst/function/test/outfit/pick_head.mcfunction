# Called as each character in the head test, once they're dressed. Gives them the head for their color.
# There are only 4 test heads, so they repeat. Each skin also has to be listed in geyser/custom_mappings/heads.json.
scoreboard players set .heads myst 4
scoreboard players operation .head myst = @s myst.color
scoreboard players operation .head myst %= .heads myst
# Red: apple
execute if score .head myst matches 0 run function myst:test/outfit/wear_head {texture:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVlZTJkZWJlZmY0MmQ5YTk1ODQyODg0MDY4MDIwNDE3OWUyM2NiYmRhZmQ2MDQwMTAxNTAzZTFiOGY1NTgyNyJ9fX0="}
# Blue: squid
execute if score .head myst matches 1 run function myst:test/outfit/wear_head {texture:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWU4OTEwMWQ1Y2M3NGFhNDU4MDIxYTA2MGY2Mjg5YTUxYTM1YTdkMzRkOGNhZGRmYzNjZGYzYjJjOWEwNzFhIn19fQ=="}
# Yellow: ocelot
execute if score .head myst matches 2 run function myst:test/outfit/wear_head {texture:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTE4YjZiNzk3ODMzNjhkZmUwMDQyOTg1MTEwZGEzNjZmOWM3ODhiNDUwOTdhM2VhNmQwZDlhNzUzZTlmNDJjNiJ9fX0="}
# Green: creeper
execute if score .head myst matches 3 run function myst:test/outfit/wear_head {texture:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYmE1ZTk1NzM1YTNmMzc3MmIxYjQ4NWUxNTAyODA3YWUzOTZhNzJjNjFiZmQzNmFiNDFmYTcxYmVjMmY2NGFhMiJ9fX0="}
