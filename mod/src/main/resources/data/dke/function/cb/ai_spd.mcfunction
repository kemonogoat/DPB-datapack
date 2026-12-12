# Ultimate v217: pasa la velocidad $vm dke.cb (%) al mod DPB AI. Ejecutor: global. Forzar: /function dke:cb/ai_spd
execute store result storage dke:cb ai.m double 0.01 run scoreboard players get $vm dke.cb
function dke:cb/ai_m with storage dke:cb ai
