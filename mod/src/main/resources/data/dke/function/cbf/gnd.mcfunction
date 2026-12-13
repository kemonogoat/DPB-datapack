# Ultimate v220: guarda en $gy (decimas) la altura del suelo del marcador dke.cbf.pt (debe estar en el suelo) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute store result score $gy dke.cbf run data get entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] Pos[1] 10
