# DPB mod 1.0: estela de la magical fire charge con el mod (cinta naranja y orbe, se pone una vez por carga) + una chispa morada / ejecutor: carga bl_ball / forzar: /function dke:force/bilinear_bouncing
# DPB mod 1.0.4: estela del mod morada y mas gruesa (antes naranja 0.32) / ejecutor: bola / forzar: /function dke:force/bilinear_bouncing o trilinear_bouncing
# DPB mod 1.0.5: bola de fuego morada (gota con mecha y cola corta que envuelve toda la bola: ancho = orb*2.4) en vez de la linea larga
execute unless entity @s[tag=bl_tr] run dpbvfx comet @s 2.1 b04cff
tag @s add bl_tr
particle minecraft:dust{color:[0.65,0.2,1.0],scale:0.9} ~ ~ ~ 0.3 0.3 0.3 0 1 force
