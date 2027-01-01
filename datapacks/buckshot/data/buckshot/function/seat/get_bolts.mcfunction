# Called as a seat with at least 1 charge. Takes how many.
data modify storage buckshot:text bolts set value {text:"\n",color:"yellow",extra:[{text:""}]}
$data modify storage buckshot:text bolts.extra[0].text set from storage buckshot:const bolts[$(charges)]
