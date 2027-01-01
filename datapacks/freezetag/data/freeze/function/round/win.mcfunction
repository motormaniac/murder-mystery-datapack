# Called by the server when every hider is frozen. They stay frozen until the next round.
scoreboard players operation .reset_in freeze.global = .win_delay freeze.global
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 1 1
function freeze:round/show_countdown
