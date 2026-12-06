# Ultimate v216: en FURIOUS EYE DASH los 4 cuadrados son de obsidiana llorosa / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: un cuadrado de la rueda (block_display dke.edh.d, mismo dke.edhi que la rueda, desfase de giro o = 0/4/8/12 fotogramas = 0/22.5/45/67.5 grados) / ejecutor: rueda / forzar: /function dke:force/eye_dash
$summon minecraft:block_display ~$(dx) ~$(dy) ~$(dz) {Tags:["dke.edh.d","dke.edh.dn"],block_state:{Name:"minecraft:$(b)"},teleport_duration:$(td),interpolation_duration:1,view_range:8f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[type=minecraft:block_display,tag=dke.edh.dn] dke.edhi = @s dke.edhi
$scoreboard players set @e[type=minecraft:block_display,tag=dke.edh.dn] dke.edho $(o)
execute if entity @s[tag=dke.edh.f] run data modify entity @e[type=minecraft:block_display,tag=dke.edh.dn,limit=1] block_state.Name set value "minecraft:crying_obsidian"
tag @e[type=minecraft:block_display,tag=dke.edh.dn] remove dke.edh.dn
