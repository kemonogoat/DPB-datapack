# ejecutor: emisor en la posicion de salida (fuera de la isla). Crea un beacon de color al azar con la velocidad #v0
function dke:compat/sp_col
function dke:compat/sp_sum with storage dke:sp
scoreboard players set @e[type=minecraft:item_display,tag=dke.sp.new] dke.hzang 0
# DPB mod 1.0.8: color del pilar del mod (0 blanco, 1 rosa, 2 magenta, 3 morado, 4 oscuro)
scoreboard players operation @e[type=minecraft:item_display,tag=dke.sp.new] dke.spc = #rc dke.compat
scoreboard players operation @e[type=minecraft:item_display,tag=dke.sp.new] dke.spv = #v0 dke.compat
tag @e[type=minecraft:item_display,tag=dke.sp.new] remove dke.sp.new
