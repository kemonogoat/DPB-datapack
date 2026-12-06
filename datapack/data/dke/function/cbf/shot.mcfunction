# Ultimate v220: fireshot a medio cuerpo hacia el punto bloqueado (mismo dano que el de Crystal Raid: cr/hit_ray fuego) / ejecutor: Chimera / forzar: /function dke:force/chimera_fire
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] positioned ~ ~8 ~ facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet run function dke:cbf/shot_ray
kill @e[type=minecraft:marker,tag=dke.cb.lk]
