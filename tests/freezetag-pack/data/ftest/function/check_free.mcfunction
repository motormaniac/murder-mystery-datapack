# Called when hider A should be able to move. Takes what is being checked.
execute store result score .jump ftest run attribute @e[tag=ftest.a,limit=1] minecraft:jump_strength get 100
execute if entity @e[tag=ftest.a,tag=!freeze.frozen,predicate=!freeze:held] if score .jump ftest matches 1.. run scoreboard players set .ok ftest 1
$function ftest:pass_if {name:"$(name)"}
