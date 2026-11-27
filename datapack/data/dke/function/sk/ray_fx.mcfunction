# Ultimate v120: aviso animado: la franja se rellena de rosa desde el origen a 4 bloques por tick. Ejecutor: punto del aviso. Forzar: /function dke:force/shocktrain
scoreboard players operation $fl dke.sk = $skc dke.sk
scoreboard players operation $fl dke.sk *= $4 dke.sk
execute if score $sn dke.sk <= $fl dke.sk run particle minecraft:dust{color:[1.0,0.075,0.973],scale:0.8} ^ ^-0.4 ^ 0.3 0 0.3 0 1 force @a[distance=..160]
