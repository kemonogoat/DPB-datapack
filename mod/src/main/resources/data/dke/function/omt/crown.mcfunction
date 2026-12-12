# Ultimate v121: corona giratoria sobre el dragon mientras sostiene los tridentes (fase 1, antes de lanzar). Ejecutor: global. Forzar: /function dke:force/omnitrident (o corona_shotgun)
scoreboard players operation $ck dke.omt = $t dke.omt
scoreboard players operation $ck dke.omt %= $8 dke.omt
execute store result storage dke:omt fx.k int 1 run scoreboard players get $ck dke.omt
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~11 ~ run function dke:omt/crown_m with storage dke:omt fx
