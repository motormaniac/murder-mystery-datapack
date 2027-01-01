# Called after each check, with 1 in .ok btest if it passed. Takes what was checked. The test script looks for these messages.
$execute if score .ok btest matches 1 run say PASS $(name)
$execute unless score .ok btest matches 1 run say FAIL $(name)
scoreboard players set .ok btest 0
