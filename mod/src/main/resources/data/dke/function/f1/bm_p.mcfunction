# DPB mod 1.0.43: el beacon ya no es un modelo: item_display vacio que el mod dibuja como laser (dpbvfx pillar en bm_tick, con espiral y anillos) / ejecutor: marcador de referencia / forzar: /dpb attack cp/a<N> (rafaga de beacons)
# Beacon rosado (color del circulo 1, cmd 4210019). Ejecutor: marcador de referencia en la posicion del hueco [v33: blanco, cmd 4210022 sobre amethyst_shard; requiere DKE_rayos_blancos_resourcepack]
summon minecraft:item_display ~ ~ ~ {Tags:["dke.f1bm","dke.f1bnew","dke.f1bm_p"],teleport_duration:1}
data modify entity @e[type=minecraft:item_display,tag=dke.f1bnew,limit=1] Rotation set from entity @s Rotation
scoreboard players set @e[type=minecraft:item_display,tag=dke.f1bnew] dke.hzang 0
tag @e[type=minecraft:item_display,tag=dke.f1bnew] remove dke.f1bnew
