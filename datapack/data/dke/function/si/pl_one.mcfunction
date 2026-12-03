# Ultimate v183: macro r: una perla plana (item_display fixed = 1 pixel de grosor) que gira y flota / ejecutor: servidor en su sitio (si/pl_spawn) / forzar: function dke:force/summon_pearls
$summon minecraft:item_display ~ ~ ~ {Tags:["dke.si","dke.si.pl"],Rotation:[$(r)f,0f],item:{id:"minecraft:ender_pearl",count:1},item_display:"fixed",billboard:"fixed",teleport_duration:1,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.4f,1.4f,1.4f]}}
particle minecraft:reverse_portal ~ ~ ~ 0.2 0.2 0.2 0.3 20 force
