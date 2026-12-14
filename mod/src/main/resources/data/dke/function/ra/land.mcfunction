# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v93: se ejecuta en cada uno de los 3 centros. Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
# Ultimate v91 RAIN AMETHYST (Prime, id 29): impacto: el proyectil desaparece y sale del suelo un cluster grande. Ejecutor: global, posicion = punto de impacto (marker dke.ra.c). Forzar: /function dke:force/rain_amethyst
kill @e[type=minecraft:block_display,tag=dke.ra.p,distance=..3]
summon minecraft:block_display ~ ~ ~ {Tags:["dke.ra.s","dke.ra.big"],block_state:{Name:"minecraft:amethyst_cluster"},brightness:{sky:15,block:15},Glowing:1b,glow_color_override:12481791,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-2f,-4f,-2f],scale:[4f,4f,4f]}}
dpbvfx shape shard 1 0 E036B6 0,0.5,0,1.5,0.5,1.5,0,80
dpbvfx shape spark 1 0 81FFA1 0,1,0,0.5,1,0.5,0.1,30
playsound minecraft:block.amethyst_cluster.place hostile @a[distance=..96] ~ ~ ~ 3 0.5
playsound minecraft:block.amethyst_block.break hostile @a[distance=..96] ~ ~ ~ 3 0.6
# Ultimate v120: estallido de fragmentos y brillo que dura 5 s (dke.lng.gl). Forzar: /function dke:force/rain_amethyst
function dke:vfx/burst {r:3,c:"[1.0,0.239,0.812]"}
dpbvfx shape shard 1 0 8A8A8A 0,1,0,0.4,0.4,0.4,0.35,40
summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.gl"]}
