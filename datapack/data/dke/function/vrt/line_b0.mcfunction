# DPB mod 1.0.3: el laser es un haz del mod (rosa con nucleo blanco) de 80 bloques; se renueva cada 4 ticks (beam_tick) / ejecutor: marcador de la figura / forzar: /function dke:force/virtue_h
execute unless entity @s[tag=dke.vrt.fx] run dpbvfx beam ^ ^ ^ ^ ^ ^-80 ff13f8 0.9 5
execute if entity @s[tag=dke.vrt.fx] run dpbvfx beam ^ ^ ^ ^ ^ ^-80 ff13f8 0.45 5
