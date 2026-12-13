# ejecutor: jugador alcanzado por una flecha del arco (advancement dke:tb_hit). Empuje 2: lo empuja 3 bloques alejandose del arco (1,5 si hay pared)
advancement revoke @s only dke:tb_hit
execute at @s facing entity @e[type=minecraft:item_display,tag=dke.f1tb,limit=1] feet rotated ~ 0 run function dke:f1/tb_push
