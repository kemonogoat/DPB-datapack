# 1 s despues de empezar a disparar se apagan las columnas de las torres. DPB mod 1.0.8: las marcas del suelo (dke.ds.sga/sgb)
# se quedan todo el recorrido: el mod va borrando el tramo por el que ya paso cada laser. Ejecutor: global. Forzar: /function dke:force/deathstrike
tag @e[type=minecraft:marker,tag=dke.ds.cp] remove dke.ds.ca
tag @e[type=minecraft:marker,tag=dke.ds.cp] remove dke.ds.cb
tag @e[type=minecraft:marker,tag=dke.ds.ex] remove dke.ds.cx
