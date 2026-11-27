# ejecutor: emisor en la posicion de salida (fuera de la isla). Crea un beacon de color al azar con la velocidad #v0
function dke:compat/sp_col
function dke:compat/sp_sum with storage dke:sp
scoreboard players set @e[type=minecraft:item_display,tag=dke.sp.new] dke.hzang 0
scoreboard players operation @e[type=minecraft:item_display,tag=dke.sp.new] dke.spv = #v0 dke.compat
tag @e[type=minecraft:item_display,tag=dke.sp.new] remove dke.sp.new
