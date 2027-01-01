# Called when hider A should be frozen. Takes what is being checked.
execute store result score .jump ftest run attribute @e[tag=ftest.a,limit=1] minecraft:jump_strength get 100
execute if entity @e[tag=ftest.a,tag=freeze.frozen,predicate=freeze:held,nbt={active_effects:[{id:"minecraft:slowness",duration:-1,show_particles:0b}]}] if score .jump ftest matches 0 run scoreboard players set .ok ftest 1
$function ftest:pass_if {name:"$(name)"}
