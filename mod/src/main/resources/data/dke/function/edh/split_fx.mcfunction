# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: rotura de una rueda: trozos de obsidiana y sonido / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute at @s run particle minecraft:dust{color:[0.6,0.25,1.0],scale:1.4} ~ ~ ~ 1.2 1.2 1.2 0.3 60 force @a[distance=..96]
execute at @s run particle minecraft:dust{color:[0.85,0.35,1.0],scale:1.2} ~ ~ ~ 1.2 1.2 1.2 0.3 40 force @a[distance=..96]
execute at @s run particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0 2 force @a[distance=..96]
execute at @s run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
execute at @s run playsound minecraft:item.shield.break hostile @a[distance=..64] ~ ~ ~ 2 0.6
