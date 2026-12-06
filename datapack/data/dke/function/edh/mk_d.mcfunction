# Ultimate v211: EYE DASH: un cuadrado de la rueda (block_display dke.edh.d, mismo dke.edhi que la rueda, desfase de giro o = 0/4/8/12 fotogramas = 0/22.5/45/67.5 grados) / ejecutor: rueda / forzar: /function dke:force/eye_dash
$summon minecraft:block_display ~$(dx) ~$(dy) ~$(dz) {Tags:["dke.edh.d","dke.edh.dn"],block_state:{Name:"minecraft:$(b)"},teleport_duration:$(td),interpolation_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[type=minecraft:block_display,tag=dke.edh.dn] dke.edhi = @s dke.edhi
$scoreboard players set @e[type=minecraft:block_display,tag=dke.edh.dn] dke.edho $(o)
tag @e[type=minecraft:block_display,tag=dke.edh.dn] remove dke.edh.dn
