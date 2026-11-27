# ender_attacks:trilinear/step   (as marcador, at marcador, una vez por tick)
# t=0..19 aviso (aristas del suelo) | t=20 erupcion: nacen las paredes en secuencia (t=20,22,24,26) y el techo (t=30), todas en su tamano final | t=21..#endtick activo | despues: fin
scoreboard players operation #f0 ender_tri = #t ender_tri
scoreboard players add #f0 ender_tri 0
scoreboard players operation #f0 ender_tri %= #per ender_tri
execute store result storage ender_attacks:trilinear s0.f int 1 run scoreboard players get #f0 ender_tri
scoreboard players operation #f1 ender_tri = #t ender_tri
scoreboard players add #f1 ender_tri 25
scoreboard players operation #f1 ender_tri %= #per ender_tri
execute store result storage ender_attacks:trilinear s1.f int 1 run scoreboard players get #f1 ender_tri
scoreboard players operation #f2 ender_tri = #t ender_tri
scoreboard players add #f2 ender_tri 50
scoreboard players operation #f2 ender_tri %= #per ender_tri
execute store result storage ender_attacks:trilinear s2.f int 1 run scoreboard players get #f2 ender_tri
scoreboard players operation #f3 ender_tri = #t ender_tri
scoreboard players add #f3 ender_tri 75
scoreboard players operation #f3 ender_tri %= #per ender_tri
execute store result storage ender_attacks:trilinear s3.f int 1 run scoreboard players get #f3 ender_tri
scoreboard players operation #f4 ender_tri = #t ender_tri
scoreboard players add #f4 ender_tri 13
scoreboard players operation #f4 ender_tri %= #per ender_tri
execute store result storage ender_attacks:trilinear s4.f int 1 run scoreboard players get #f4 ender_tri
scoreboard players operation #m ender_tri = #t ender_tri
scoreboard players operation #m ender_tri %= #30 ender_tri
scoreboard players operation #m4 ender_tri = #t ender_tri
scoreboard players operation #m4 ender_tri %= #4 ender_tri
execute if score #t ender_tri matches 0 run function #ender_attacks:trilinear/on_start
execute if score #t ender_tri matches 0..19 if score #m4 ender_tri matches 0 run function ender_attacks:trilinear/telegraph
execute if score #t ender_tri matches 20 run function ender_attacks:trilinear/erupt
execute if score #t ender_tri matches 20 run function ender_attacks:trilinear/surf/spawn_w0
execute if score #t ender_tri matches 22 run function ender_attacks:trilinear/surf/spawn_w1
execute if score #t ender_tri matches 24 run function ender_attacks:trilinear/surf/spawn_w2
execute if score #t ender_tri matches 26 run function ender_attacks:trilinear/surf/spawn_w3
execute if score #t ender_tri matches 30 run function ender_attacks:trilinear/surf/spawn_c0
scoreboard players operation #m40 ender_tri = #t ender_tri
scoreboard players operation #m40 ender_tri %= #40 ender_tri
execute if score #t ender_tri matches 41.. if score #m40 ender_tri matches 0 run function ender_attacks:trilinear/surf/heal
execute if score #t ender_tri matches 20.. run function ender_attacks:trilinear/active
execute if score #t ender_tri = #endtick ender_tri run function ender_attacks:trilinear/end
# Ultimate v121: efectos visuales extra de la rejilla (dke:grd/trilinear). Forzar: /function dke:force/trilinear_bouncing
scoreboard players set $-1 dke.sq -1
function dke:grd/trilinear
scoreboard players add #t ender_tri 1
