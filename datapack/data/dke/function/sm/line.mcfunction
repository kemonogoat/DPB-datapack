# Ultimate v177: INVOCACION DE CRISTALES: linea de particulas de la torre activa hacia la siguiente; crece 2 bloques por tick ($smt) / ejecutor: marcador dke.smlast / forzar: automatico
scoreboard players operation #k dke.sm = $smt dke.sm
scoreboard players operation #k dke.sm *= #4 dke.sm
execute facing entity @e[type=minecraft:marker,tag=dke.smt,limit=1] feet run function dke:sm/ln
