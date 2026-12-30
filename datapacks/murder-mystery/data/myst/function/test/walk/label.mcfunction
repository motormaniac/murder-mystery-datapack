# Called at a waypoint whose label is being drawn. Takes its number, and the number of the waypoint it connects to.
$summon minecraft:text_display ~ ~0.5 ~ {Tags:["myst.waypoint_label"],billboard:"center",text:"Waypoint $(number) (from $(parent))"}
