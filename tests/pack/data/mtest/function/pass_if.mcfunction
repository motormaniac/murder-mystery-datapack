# Called after each check, with 1 in .ok mtest if it passed. Takes what was checked. The test script looks for these messages.
$execute if score .ok mtest matches 1 run say PASS $(name)
$execute unless score .ok mtest matches 1 run say FAIL $(name)
scoreboard players set .ok mtest 0
