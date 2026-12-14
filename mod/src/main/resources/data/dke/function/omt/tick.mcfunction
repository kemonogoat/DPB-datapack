# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# OMNI-TRIDENT (v156). Llamada cada tick desde dke:p2/tick. Interruptor: $p2omt dke.compat (1 = activo). Espera inicial $ocd, $opm milesimas por tick con el dragon quieto (bosstime 219..220); espera $ocdn tras cada uso
execute unless score $ocd dke.omt matches 0.. run scoreboard players set $ocd dke.omt 200
execute unless score $act dke.omt matches 0..1 run scoreboard players set $act dke.omt 0
execute if score $act dke.omt matches 0 if score $ocd dke.omt matches 1.. run scoreboard players remove $ocd dke.omt 1
scoreboard players remove @a[scores={dke.omx=1..}] dke.omx 1
execute if score $act dke.omt matches 1 run function dke:omt/run
execute if score $act dke.omt matches 1 if score $t dke.omt matches 8000.. run function dke:omt/end
execute if score $act dke.omt matches 0 as @e[type=minecraft:ender_dragon,tag=dke.omt.mark] run function dke:omt/unmark
execute if score $act dke.omt matches 0 if entity @e[tag=dke.omt,limit=1] run kill @e[tag=dke.omt]

# v187: se lanza SIEMPRE que acabe su cooldown ($ocd), sin importar que otro ataque este haciendo el dragon (no usa tirada ni ventana de bosstime)
# Ultimate v123: MODO TEST: no se lanza solo (los force/* siguen). Activar: /function dke:test/on
execute unless score $test dke.compat matches 1 if score $p2omt dke.compat matches 1 unless score $seq dke.compat matches 1 if score $act dke.omt matches 0 if score $ocd dke.omt matches 0 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:omt/start
