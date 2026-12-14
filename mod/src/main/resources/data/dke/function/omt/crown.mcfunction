# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ultimate v121: corona giratoria sobre el dragon mientras sostiene los tridentes (fase 1, antes de lanzar). Ejecutor: global. Forzar: /function dke:force/omnitrident (o corona_shotgun)
# DPB mod 1.0.33: en CORONA SHOTGUN la corona es de lineas del mod (lines crown: aro, 6 puntas y arcos electricos, oro y azul) y no se dibujan los fotogramas de particulas. Ejecutor: global. Forzar: /dpb attack corona_shotgun
execute if score $cs dke.omt matches 1 as @n[type=minecraft:ender_dragon,tag=dke.omt.mark] at @s run dpbvfx lines crown ~ ~11 ~ 6 0 FFC23D 3
execute if score $cs dke.omt matches 1 run return 0
scoreboard players operation $ck dke.omt = $t dke.omt
scoreboard players operation $ck dke.omt %= $8 dke.omt
execute store result storage dke:omt fx.k int 1 run scoreboard players get $ck dke.omt
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~11 ~ run function dke:omt/crown_m with storage dke:omt fx
