# Ultimate v133: cuenta la vida del rayo; a los 100 ticks devuelve el bloque. Ejecutor: marcador dke.sd.gw (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sd 1
# Ultimate v135: anillo de fuego de alma los primeros 3 s. Forzar: /function dke:force/soul_drill
scoreboard players operation $gm dke.sd = @s dke.sd
scoreboard players operation $gm dke.sd %= $3 dke.sd
execute if score @s dke.sd matches ..60 if score $gm dke.sd matches 0 run function dke:sd/gw_ring
execute if score @s dke.sd matches 100.. run function dke:sd/gw_end with entity @s data
