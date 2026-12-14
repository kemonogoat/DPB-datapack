# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.44: ondas de VIRTUE (planewave y sigil) del mismo color que la figura (c68cff) / ejecutor: el de VIRTUE / forzar: /dpb attack virtue_v
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Mientras dura el laser (t=41..160): flash en el centro de la figura 3 veces por segundo (cada 0,33 s: offsets 0,7,13 de cada segundo -> huecos de 7,6,7 ticks, media 6,67 = 0,33 s), reloj de totems, lineas crit hacia los dos lados (cada 2 ticks) y contacto -> explosion de creeper cargado.
scoreboard players operation $ml dke.vrt = $t dke.vrt
scoreboard players remove $ml dke.vrt 41
scoreboard players operation $ml dke.vrt %= $4 dke.vrt
execute if score $ml dke.vrt matches 0 run scoreboard players set $l dke.vrt 0
execute if score $ml dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/line_f0
execute if score $ml dke.vrt matches 0 run scoreboard players set $l dke.vrt 0
execute if score $ml dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/line_b0
scoreboard players set $n dke.vrt 0
execute as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/touch_f0
scoreboard players set $n dke.vrt 0
execute as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/touch_b0
scoreboard players operation $mf dke.vrt = $t dke.vrt
scoreboard players remove $mf dke.vrt 41
scoreboard players operation $mf dke.vrt %= $20 dke.vrt
execute if score $mf dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/flash
execute if score $mf dke.vrt matches 7 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/flash
execute if score $mf dke.vrt matches 13 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/flash
# v89: ojo de ender a cada lado, 1 por segundo (t=41,61,81,101,121,141 = 6 disparos)
scoreboard players operation $me dke.vrt = $t dke.vrt
scoreboard players remove $me dke.vrt 41
scoreboard players operation $me dke.vrt %= $20 dke.vrt
# DPB mod 1.0.6: en FURIOUS VIRTUE-H salen ojos de TODAS las lineas (tambien de las 4 extra dke.vrt.fx), no solo de la del medio / forzar: /function dke:force/furious_virtue_h
execute if score $me dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/eye_fire
# v86: particulas que convergen al centro de la figura durante el laser
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/conv
# DPB mod 1.0.16: 2a onda 1 s despues; ondas del mod (anillos paralelos al plano del ojo, con su inclinacion; dano 16, dpb.ai.dragon.PlaneWave) en vez de marcadores con particulas / ejecutor: marcador dke.vrt.fig / forzar: /function dke:force/virtue_h
execute if score $t dke.vrt matches 61 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run dpbvfx planewave ~ ~ ~ ^ ^ ^1 c68cff 16
