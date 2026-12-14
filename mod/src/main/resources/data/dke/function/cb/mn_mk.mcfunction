execute positioned over motion_blocking_no_leaves positioned ~ ~0.05 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.cb.mn","dke.cb.new"],glow_color_override:11141290,item:{id:"illagerinvasion:magical_fire_charge",count:1},item_display:"fixed",billboard:"fixed",teleport_duration:1,view_range:6f,brightness:{sky:7,block:7},transformation:{left_rotation:[-0.70711f,0f,0f,0.70711f],right_rotation:[0f,0f,0f,1f],scale:[2.2f,2.2f,2.2f],translation:[0f,0f,0f]}}
playsound minecraft:block.piston.contract hostile @a[distance=..40] ~ ~ ~ 1 1.4
scoreboard players operation @e[type=minecraft:item_display,tag=dke.cb.new] dke.cbg = $grp dke.cb
scoreboard players set @e[type=minecraft:item_display,tag=dke.cb.new] dke.lst 0
tag @e[type=minecraft:item_display,tag=dke.cb.new] remove dke.cb.new
