# DPB mod 1.0.6: aviso del DEATHSTRIKE con el mod (cada 2 ticks, vida 4 = se mantiene): columnas de luz en las torres
# (roja = laser rojo, negra = laser negro) y marcas en el suelo que siguen el terreno: lineas rojas por donde pasara el
# laser rojo y negras por donde pasara el negro. Antes: particulas dust. Ejecutor: global. Forzar: /function dke:force/deathstrike
execute as @e[type=minecraft:marker,tag=dke.ds.ca] at @s run dpbvfx dsline ~ ~ ~ ~ ~30 ~ red 0.45 4
execute as @e[type=minecraft:marker,tag=dke.ds.cb] at @s run dpbvfx dsline ~ ~ ~ ~ ~30 ~ black 0.55 4
execute as @e[type=minecraft:marker,tag=dke.ds.cx] at @s run dpbvfx dsline ~ ~ ~ ~ ~30 ~ red 0.45 4
execute as @e[type=minecraft:marker,tag=dke.ds.sga] at @s run function dke:ds/line_a
execute as @e[type=minecraft:marker,tag=dke.ds.sgb] at @s run function dke:ds/line_b
