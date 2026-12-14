# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.3: el laser es un haz del mod (rosa con nucleo blanco) de 80 bloques; se renueva cada 4 ticks (beam_tick) / ejecutor: marcador de la figura / forzar: /function dke:force/virtue_h
execute unless entity @s[tag=dke.vrt.fx] run dpbvfx beam ^ ^ ^ ^ ^ ^-80 3dff6e 0.9 5
execute if entity @s[tag=dke.vrt.fx] run dpbvfx beam ^ ^ ^ ^ ^ ^-80 3dff6e 0.45 5
