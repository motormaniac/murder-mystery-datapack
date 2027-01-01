# Called when the current player uses a Magnifying Glass. Only they see the shell.
execute store result score .live buckshot run data get storage buckshot:game shells[0].live
data modify storage buckshot:text secret set value {text:"The current shell is blank",color:"gray"}
execute if score .live buckshot matches 1 run data modify storage buckshot:text secret set value {text:"The current shell is live",color:"red"}
function buckshot:item/tell_secret
