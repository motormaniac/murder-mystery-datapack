# Called for the shell the Burner Phone picked. Takes its index and its number, counting the current shell as 1.
$execute store result score .live buckshot run data get storage buckshot:game shells[$(index)].live
$data modify storage buckshot:text secret set value {text:"Counting the current shell as 1, shell $(number) is blank",color:"gray"}
$execute if score .live buckshot matches 1 run data modify storage buckshot:text secret set value {text:"Counting the current shell as 1, shell $(number) is live",color:"red"}
