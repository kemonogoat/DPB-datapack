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
