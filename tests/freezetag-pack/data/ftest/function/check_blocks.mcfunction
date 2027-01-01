# Called after placing blocks. Takes what they should look like, how many should be tracked, and what is being checked.
execute store result score .n ftest if entity @e[type=marker,tag=freeze.block]
$execute if score .n ftest matches $(count) if block 8 101 8 $(block) if block 7 98 2 $(block) if block 8 101 7 white_wool unless entity @e[type=item] run scoreboard players set .ok ftest 1
$function ftest:pass_if {name:"$(name)"}
