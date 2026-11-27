# ender_attacks:bilinear/step   (as marcador, at marcador, una vez por tick)
# t=0..19 aviso (linea del suelo) | t=20 erupcion (borde + cremas) | t=21..#endtick activo | despues: fin
scoreboard players operation #f0 ender_bil = #t ender_bil
scoreboard players add #f0 ender_bil 0
scoreboard players operation #f0 ender_bil %= #per ender_bil
execute store result storage ender_attacks:bilinear s0.f int 1 run scoreboard players get #f0 ender_bil
scoreboard players operation #f1 ender_bil = #t ender_bil
scoreboard players add #f1 ender_bil 23
scoreboard players operation #f1 ender_bil %= #per ender_bil
execute store result storage ender_attacks:bilinear s1.f int 1 run scoreboard players get #f1 ender_bil
scoreboard players operation #m ender_bil = #t ender_bil
scoreboard players operation #m ender_bil %= #30 ender_bil
scoreboard players operation #m4 ender_bil = #t ender_bil
scoreboard players operation #m4 ender_bil %= #4 ender_bil
execute if score #t ender_bil matches 0 run function #ender_attacks:bilinear/on_start
execute if score #t ender_bil matches 0..19 if score #m4 ender_bil matches 0 run function ender_attacks:bilinear/telegraph
execute if score #t ender_bil matches 20 run function ender_attacks:bilinear/erupt
execute if score #t ender_bil matches 20.. run function ender_attacks:bilinear/active
execute if score #t ender_bil = #endtick ender_bil run function ender_attacks:bilinear/end
# Ultimate v121: efectos visuales extra de la rejilla (dke:grd/bilinear). Forzar: /function dke:force/bilinear_bouncing
scoreboard players set $-1 dke.sq -1
function dke:grd/bilinear
scoreboard players add #t ender_bil 1
