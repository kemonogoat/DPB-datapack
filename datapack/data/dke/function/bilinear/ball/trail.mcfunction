# DPB mod 1.0: estela de la magical fire charge con el mod (cinta naranja y orbe, se pone una vez por carga) + una chispa morada / ejecutor: carga bl_ball / forzar: /function dke:force/bilinear_bouncing
execute unless entity @s[tag=bl_tr] run dpbvfx trail @s ff8a2a 0.32 16 0.45
tag @s add bl_tr
particle minecraft:dust{color:[0.65,0.2,1.0],scale:0.9} ~ ~ ~ 0.3 0.3 0.3 0 1 force
