# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# GRAVITY-SHOCK (v97). Llamada cada tick desde dke:p2/tick (antes que VIRTUE/BLAST). Interruptor: $p2gs dke.compat (1 = activo). Ataque RARO: espera $gcd ($gcd: 100 ticks tras cargar y $gcdn=200 tras cada uso en el modo test v98; originales 600 y 2400) y luego $gpm milesimas por tick (test 50; original 3) con el dragon quieto.
execute unless score $gcd dke.gs matches 0.. run scoreboard players set $gcd dke.gs 100
execute if score $act dke.gs matches 0 if score $gcd dke.gs matches 1.. run scoreboard players remove $gcd dke.gs 1
execute if score $act dke.gs matches 1 run function dke:gsh/run
# Ultimate v123: MODO TEST: no se lanza solo (los force/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 if score $p2gs dke.compat matches 1 if score $algs dke.sq matches 1 unless score $seq dke.compat matches 1 unless score $act dke.ds matches 1 unless score $act dke.ebl matches 1 if score $act dke.gs matches 0 if score $gcd dke.gs matches 0 unless score $act dke.vrt matches 1 unless score $act dke.lzr matches 1 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0,trueEnding_bosstime=219..220},limit=1] at @s run function dke:gsh/roll
