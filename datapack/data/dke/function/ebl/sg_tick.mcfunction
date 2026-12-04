# Ultimate v152: la espada que crece sigue al objetivo (mismo hueco que sword_l/r) y avanza un fotograma ($f dke.ebx). Ejecutor: marcador C o jugador, en ~ ~1 ~. Forzar: /function dke:force/ender_blade
tp @e[type=minecraft:item_display,tag=dke.ebl.sgl,distance=..10,sort=nearest,limit=1] ~3.18 ~ ~-3.23
tp @e[type=minecraft:item_display,tag=dke.ebl.sgr,distance=..10,sort=nearest,limit=1] ~-3.18 ~ ~-3.23
execute as @e[type=minecraft:item_display,tag=dke.ebl.sg,distance=..10,sort=nearest,limit=1] run function dke:ebl/sg_f
execute if score $f dke.ebx matches 5 run particle minecraft:reverse_portal ~ ~ ~ 2 0.3 2 0.05 10 force @a[distance=..64]
