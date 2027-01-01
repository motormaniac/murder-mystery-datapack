# Called by the server when every hider is frozen. Unfreezes them and starts the countdown to the next round.
scoreboard players operation .reset_in freeze.global = .win_delay freeze.global
# Dead players are only found by @a.
execute as @e[tag=freeze.frozen] run function freeze:hider/release
execute as @a[tag=freeze.frozen] run function freeze:hider/release
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 1 1
function freeze:round/show_countdown
