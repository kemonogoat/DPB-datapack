# Etapa 3: (v305) un OJO DE ENDER grande (antes la galaxia) aparece 38 bloques sobre el punto donde estara el dragon. Dura $L ticks (por defecto 360)
scoreboard players set $p1s dke.compat 3
scoreboard players set $p1i dke.p1s 0
scoreboard players operation $F dke.p1s = $L dke.p1s
scoreboard players remove $F dke.p1s 22
scoreboard players set $sdy dke.p1s 3600
scoreboard players operation $sdy dke.p1s /= $F dke.p1s
scoreboard players set $sy dke.p1s 3800
scoreboard players operation $ti dke.p1s = $F dke.p1s
scoreboard players set $ang dke.p1s 0
kill @e[type=minecraft:item_display,tag=dke.p1star]
summon minecraft:item_display ~ ~38 ~ {Tags:["dke.p1s","dke.p1star"],item:{id:"minecraft:ender_eye",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:1,interpolation_duration:1,view_range:3f,Glowing:1b,glow_color_override:10204415,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[8f,8f,8f],right_rotation:[0f,0f,0f,1f]}}
