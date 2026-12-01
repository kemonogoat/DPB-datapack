# Ultimate v177: INVOCACION DE CRISTALES: un brazo por vuelta (#a angulo, #st paso, #k brazos que faltan) / ejecutor: marcador dke.smc / forzar: automatico
execute store result storage dke:sm a int 1 run scoreboard players get #a dke.sm
function dke:sm/arm with storage dke:sm
scoreboard players operation #a dke.sm += #st dke.sm
scoreboard players remove #k dke.sm 1
execute if score #k dke.sm matches 1.. run function dke:sm/sp_loop
