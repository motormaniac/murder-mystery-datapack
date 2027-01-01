# Called as a seat that can be chosen, at the current player's seat. Takes the button's text, place and action.
$function buckshot:panel/add {x:$(x),y:1.9,width:0.85,action:$(action),target:$(target),text:'[{text:"$(verb)",color:"$(color)"},{entity:"@e[tag=buckshot.named]",nbt:"data.name",interpret:true}]'}
