# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# Ataque del dragon (fase 2): 4 formas de aviso (blanco -> negro) sobre el jugador mas cercano, laser instantaneo y explosion de creeper cargado en el suelo marcado.
# Llamada cada tick desde dke:p2/tick. Interruptor: $p2laser dke.compat (1 = activo). Estado: $act/$t/$n/$m en dke.lzr.
# v73: cooldown de 1 s (20 ticks) entre ataques ($cd); se arma en lzr/end. Sin probabilidad: ataca en cuanto acaba el cooldown
execute unless score $cd dke.lzr matches 0.. run scoreboard players set $cd dke.lzr 0
execute if score $cd dke.lzr matches 1.. run scoreboard players remove $cd dke.lzr 1
execute if score $act dke.lzr matches 1 run function dke:lzr/run
# Ultimate v123: MODO TEST: no se lanza solo (los force/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 if score $p2laser dke.compat matches 1 if score $allzr dke.sq matches 1 unless score $seq dke.compat matches 1 unless score $act dke.ds matches 1 unless score $act dke.ebl matches 1 unless score $act dke.gs matches 1 if score $act dke.lzr matches 0 if score $cd dke.lzr matches 0 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0,trueEnding_bosstime=219..220},limit=1] at @s run function dke:lzr/start
