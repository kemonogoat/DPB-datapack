# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DEATHSTRIKE (v140). Llamada cada tick desde dke:p2/tick. Interruptor: $p2ds dke.compat (1 = activo). Espera inicial $dcd, $dpm milesimas por tick con el dragon quieto (bosstime 219..220); espera $dcdn tras cada uso. Estado en dke.ds: $act/$t/$ph/$s/$w.
execute unless score $dcd dke.ds matches 0.. run scoreboard players set $dcd dke.ds 200
execute unless score $act dke.ds matches 0..1 run scoreboard players set $act dke.ds 0
execute if score $act dke.ds matches 0 if score $dcd dke.ds matches 1.. run scoreboard players remove $dcd dke.ds 1
execute if score $act dke.ds matches 1 run function dke:ds/run
# v202: DEATHSTRIKE dura 1 minuto (1200 ticks desde ds/start; $rmax=99 para que repita pasadas hasta entonces); si no ha terminado antes se corta aqui (ds/end limpia). Antes: dura 40 + 160 + 40 + $rmax pasadas (aviso 200 + disparo ~250 + 20 de pausa cada una)
execute if score $act dke.ds matches 1 if score $t dke.ds matches 1200.. run function dke:ds/end
execute if score $act dke.ds matches 0 as @e[type=minecraft:ender_dragon,tag=dke.ds.mark] run function dke:ds/unmark
execute if score $act dke.ds matches 0 if entity @e[type=minecraft:marker,tag=dke.ds,limit=1] run kill @e[type=minecraft:marker,tag=dke.ds]

# v187: ya no hay tirada: lo arranca p2/sched al bajar la vida de Prime a 66 % y a 33 % (una sola vez cada umbral)
