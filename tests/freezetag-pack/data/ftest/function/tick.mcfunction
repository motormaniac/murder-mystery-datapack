# Called every tick. Runs each step of the freeze tag test at a set time. Mannequins stand in for players.
scoreboard objectives add ftest dummy
scoreboard players add .time ftest 1
execute if score .time ftest matches 1 run forceload add 0 0
execute if score .time ftest matches 20 run function ftest:spawn
execute if score .time ftest matches 22 run function ftest:check_start
# Each tap is more than 10 ticks after the last, since a mannequin can't be hurt again sooner.
execute if score .time ftest matches 25 run function ftest:tap {from:"b",to:"a"}
execute if score .time ftest matches 25 run function ftest:check_free {name:"hiders can't freeze hiders"}
execute if score .time ftest matches 40 run function ftest:tap {from:"s",to:"a"}
execute if score .time ftest matches 40 run function ftest:check_frozen {name:"a seeker freezes a hider"}
execute if score .time ftest matches 41 run effect clear @e[tag=ftest.a] minecraft:slowness
execute if score .time ftest matches 43 run function ftest:check_frozen {name:"losing the slowness gives it back"}
execute if score .time ftest matches 55 run function ftest:tap {from:"s",to:"a"}
execute if score .time ftest matches 55 run function ftest:check_frozen {name:"a seeker can't unfreeze a hider"}
# Frozen hiders can't unfreeze others.
execute if score .time ftest matches 56 run tag @e[tag=ftest.b] add freeze.frozen
execute if score .time ftest matches 70 run function ftest:tap {from:"b",to:"a"}
execute if score .time ftest matches 70 run function ftest:check_frozen {name:"a frozen hider can't unfreeze a hider"}
execute if score .time ftest matches 71 as @e[tag=ftest.b] run function freeze:hider/release
execute if score .time ftest matches 85 run function ftest:tap {from:"b",to:"a"}
execute if score .time ftest matches 85 run function ftest:check_free {name:"a hider unfreezes a hider"}
# Unfrozen at 85, so safe until 125.
execute if score .time ftest matches 124 run function ftest:tap {from:"s",to:"a"}
execute if score .time ftest matches 124 run function ftest:check_free {name:"an unfrozen hider is safe for 40 ticks"}
execute if score .time ftest matches 136 run function ftest:tap {from:"s",to:"a"}
execute if score .time ftest matches 136 run function ftest:check_frozen {name:"an unfrozen hider can be frozen again later"}
execute if score .time ftest matches 138 run function ftest:check_refill
execute if score .time ftest matches 138 run function ftest:check_powerups
execute if score .time ftest matches 138 run function ftest:check_timer {range:"270..290",name:"powerups are 20 seconds apart"}
execute if score .time ftest matches 142 run function ftest:check_lit
execute if score .time ftest matches 180 run function ftest:check_exploded
# Freeze everyone else too, so the seeker wins. The next round starts 100 ticks later.
execute if score .time ftest matches 139 run function ftest:check_no_win
execute if score .time ftest matches 140 run function ftest:tap {from:"s",to:"b"}
execute if score .time ftest matches 140 run function ftest:tap {from:"s",to:"c"}
execute if score .time ftest matches 143 run function ftest:check_win
execute if score .time ftest matches 160 run function ftest:tap {from:"s",to:"c"}
execute if score .time ftest matches 160 run function ftest:check_paused
execute if score .time ftest matches 237 run function ftest:check_waiting
execute if score .time ftest matches 245 run function ftest:check_new_round {seekers:1,hiders:3,name:"a new round has 1 different seeker, and nobody is frozen"}
# The timer waits during a countdown, and starts over each round.
execute if score .time ftest matches 245 run function ftest:check_timer {range:"390..400",name:"the powerup timer starts over in a new round"}
execute if score .time ftest matches 246 run scoreboard players set .next_powerup freeze.global 2
execute if score .time ftest matches 249 run function ftest:check_timer {range:"395..400",name:"the powerup timer repeats"}
# Win again with 2 seekers.
execute if score .time ftest matches 250 run team join freeze.seeker @e[tag=ftest.player,team=freeze.hider,limit=1]
execute if score .time ftest matches 250 run function ftest:freeze_all
execute if score .time ftest matches 355 run function ftest:check_new_round {seekers:2,hiders:2,name:"a new round keeps the number of seekers, and picks different ones"}
# Stop during a countdown.
execute if score .time ftest matches 360 run function ftest:freeze_all
execute if score .time ftest matches 365 run function freeze:stop
execute if score .time ftest matches 367 run function ftest:check_stop
execute if score .time ftest matches 370 run say DONE
