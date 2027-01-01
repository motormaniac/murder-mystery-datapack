# Called as and at each taken seat while no game is running.
tag @s add buckshot.viewer
execute if score .players buckshot matches 2.. run function buckshot:panel/add {x:0,y:1.9,width:1.0,action:3,target:0,text:'{text:"Start",color:"green",bold:true}'}
execute if score .players buckshot matches ..1 run function buckshot:panel/add {x:0,y:1.9,width:1.0,action:0,target:0,text:'{text:"Waiting for players",color:"gray"}'}
tag @s remove buckshot.viewer
