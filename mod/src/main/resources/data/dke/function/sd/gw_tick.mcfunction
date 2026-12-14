# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v133: cuenta la vida del rayo; a los 100 ticks devuelve el bloque. Ejecutor: marcador dke.sd.gw (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sd 1
# Ultimate v201: quitado el anillo de soul fire (sd/gw_ring borrado) de los rayos de las grietas de SOUL DRILL / FURIOUS DRILL / ejecutor: marcador dke.sd.gw / forzar: /function dke:force/soul_drill
execute if score @s dke.sd matches 100.. run function dke:sd/gw_end with entity @s data
