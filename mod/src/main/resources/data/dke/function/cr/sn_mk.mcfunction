# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
summon minecraft:item_display ~ ~1 ~ {Tags:["dke.cr.pj","dke.cr.pjn"],teleport_duration:1,view_range:4f,brightness:{sky:15,block:15},item:{id:"minecraft:echo_shard",count:1},item_display:"fixed",transformation:{left_rotation:[-0.2706f,-0.65328f,0.2706f,0.65328f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],translation:[0f,0f,0f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpt 4
function dke:cr/pj_init
