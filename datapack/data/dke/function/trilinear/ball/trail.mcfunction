# DPB mod 1.0: estela de la magical fire charge con el mod (cinta naranja y orbe, se pone una vez por carga) + una chispa morada / ejecutor: carga tl_ball / forzar: /function dke:force/trilinear_bouncing
# DPB mod 1.0.4: estela del mod morada y mas gruesa (antes naranja 0.32) / ejecutor: bola / forzar: /function dke:force/bilinear_bouncing o trilinear_bouncing
execute unless entity @s[tag=tl_tr] run dpbvfx trail @s b04cff 0.75 18 0.7
tag @s add tl_tr
particle minecraft:dust{color:[0.65,0.2,1.0],scale:0.9} ~ ~ ~ 0.3 0.3 0.3 0 1 force
