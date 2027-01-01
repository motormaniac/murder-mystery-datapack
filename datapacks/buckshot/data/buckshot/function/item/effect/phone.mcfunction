# Called when the current player uses a Burner Phone. Only they learn about a random shell after the current one.
execute store result score .size buckshot if data storage buckshot:game shells[]
scoreboard players remove .size buckshot 1
data modify storage buckshot:text secret set value {text:"How unfortunate... there are no later shells",color:"gray"}
execute if score .size buckshot matches 1.. run function buckshot:item/effect/phone_pick
function buckshot:item/tell_secret
