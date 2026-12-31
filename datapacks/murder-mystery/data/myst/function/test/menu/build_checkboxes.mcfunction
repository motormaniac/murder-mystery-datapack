# Called when a checkbox menu is being built. The checkboxes are in the options list.
execute store result storage myst:menu title.picks int 1 run scoreboard players get .test_picks myst.global
function myst:test/menu/set_title with storage myst:menu title
data modify storage myst:menu dialog.inputs set from storage myst:menu options
data modify storage myst:menu dialog.actions set value [{label:"Confirm",action:{type:"minecraft:dynamic/run_command",template:""}}]

# A trigger can only send one number, so each checkbox is a digit, after a leading 1. 1 is ticked and 0 isn't.
execute if score .count myst matches 1 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)"
execute if score .count myst matches 2 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)"
execute if score .count myst matches 3 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)"
execute if score .count myst matches 4 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)"
execute if score .count myst matches 5 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)$(box4)"
execute if score .count myst matches 6 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)$(box4)$(box5)"
execute if score .count myst matches 7 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)$(box4)$(box5)$(box6)"
execute if score .count myst matches 8 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)$(box4)$(box5)$(box6)$(box7)"
execute if score .count myst matches 9 run data modify storage myst:menu dialog.actions[0].action.template set value "trigger myst.pick set 1$(box0)$(box1)$(box2)$(box3)$(box4)$(box5)$(box6)$(box7)$(box8)"
