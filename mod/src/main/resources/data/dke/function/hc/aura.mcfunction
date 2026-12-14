# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v122: aura del mutante y barra de carga ($hct/1200) mientras carga. Ejecutor: mutante (dke.hce). Forzar: /function dke:force/furious_hypercharge
dpbvfx shape glow 2.0 0 [0.902,0.796,0.271] 0,1.5,0,0.8,1.5,0.8,0,4
dpbvfx shape portal 1 0 FFE14D 0,1.5,0,0.8,1.5,0.8,0.05,4
execute if score $hcm dke.hc matches 0 run function dke:vfx/ar_2 {c:"[1.0,0.882,0.302]",s:1.5}
execute if score $hcm dke.hc matches 10 run function dke:vfx/ar_2 {c:"[1.0,0.882,0.302]",s:1.5}
scoreboard players operation $hk dke.hc = $hct dke.hc
scoreboard players set $120 dke.hc 120
scoreboard players operation $hk dke.hc /= $120 dke.hc
execute if score $hk dke.hc matches 11.. run scoreboard players set $hk dke.hc 10
execute store result storage dke:hc fx.k int 1 run scoreboard players get $hk dke.hc
execute positioned ~ ~4.6 ~ run function dke:hc/bar with storage dke:hc fx
