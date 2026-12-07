execute if score @s dke.seq matches 1 run return 0
execute if score @s dke.phase matches 0 run return 0
# Como el dragon real, en su posicion: lo mantiene dentro del rango normal. Sin mobGriefing el dragon atraviesa el terreno sin romperlo.
# lejos del centro (mas de ~120 bloques en X o Z): lo acerca 40 bloques hacia el centro por comprobacion
execute unless entity @s[nbt={DragonPhase:9}] unless entity @s[x=-120,y=-64,z=-120,dx=240,dy=600,dz=240] facing 0 90 0 run tp @s ^ ^ ^40
# demasiado alto / demasiado bajo
execute unless entity @s[nbt={DragonPhase:9}] if entity @s[y=170,dy=500] run tp @s ~ 140 ~
execute unless entity @s[nbt={DragonPhase:9}] if entity @s[y=-64,dy=108] run tp @s ~ 70 ~
# dentro del terreno o de una estructura: lo sube 3 bloques sobre el punto mas alto de esa columna
execute unless entity @s[nbt={DragonPhase:9}] unless block ~ ~1 ~ #true_ending:permeable positioned over motion_blocking_no_leaves run tp @s ~ ~3 ~
# DPB mod 1.0: con la IA de vuelo del mod ($brain dke.compat 1) estos empujones no se hacen: DragonBrain lleva al dragon con objetivos de vuelo.
# v27: PREFERENCIA (empuje suave, no teletransporte): el dragon tiende a quedarse a <= 70 bloques del centro y a y <= 140 para que siempre haya accion en medio. Fuera de esa zona se le empuja cada tick (mas fuerte cuanto mas se aleja); la IA vanilla sigue pudiendo salir un poco
execute unless score $brain dke.compat matches 1 unless entity @s[nbt={DragonPhase:9}] positioned 0 ~ 0 unless entity @s[distance=..70] at @s facing 0 ~ 0 run tp @s ^ ^ ^0.3
execute unless score $brain dke.compat matches 1 unless entity @s[nbt={DragonPhase:9}] positioned 0 ~ 0 unless entity @s[distance=..95] at @s facing 0 ~ 0 run tp @s ^ ^ ^0.5
execute unless score $brain dke.compat matches 1 unless entity @s[nbt={DragonPhase:9}] if entity @s[y=140,dy=29] run tp @s ~ ~-0.4 ~
