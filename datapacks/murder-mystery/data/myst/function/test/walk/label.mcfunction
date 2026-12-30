# Called at a new waypoint. Takes its number, and the number of the waypoint it connects to.
$summon minecraft:text_display ~ ~0.5 ~ {Tags:["myst.waypoint_label"],billboard:"center",text:"Waypoint $(number) (from $(parent))"}
