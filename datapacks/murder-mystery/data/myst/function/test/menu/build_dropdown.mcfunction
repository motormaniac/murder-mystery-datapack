# Called when a dropdown menu is being built. The names are in the options list.
data modify storage myst:menu dialog.inputs set value [{type:"minecraft:single_option",key:"choice",label:"Character",options:[]}]
data modify storage myst:menu dialog.inputs[0].options set from storage myst:menu options
data modify storage myst:menu dialog.inputs[0].options append value {id:"-1",display:"Skip"}
data modify storage myst:menu dialog.actions set value [{label:"Confirm",action:{type:"minecraft:dynamic/run_command",template:"trigger myst.pick set $(choice)"}}]
