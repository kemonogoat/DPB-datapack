# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v93 RAIN AMETHYST (Prime, id 29): linea de tiempo ($rat): 2 vuelo, 22 impacto, 22-61 ola 1, 62-121 ola 2, 122-181 ola 3, 190 fin; las 3 zonas a la vez. Ejecutor: global, cada tick desde p2/sched. Forzar: /function dke:force/rain_amethyst
scoreboard players add $rat dke.ra 1
scoreboard players operation $ra4 dke.ra = $rat dke.ra
scoreboard players operation $ra4 dke.ra %= $4 dke.ra
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ra.mark,limit=1] run return run function dke:ra/end
execute unless entity @e[type=minecraft:marker,tag=dke.ra.c,limit=1] run return run function dke:ra/end
execute if score $rat dke.ra matches 2 as @e[type=minecraft:block_display,tag=dke.ra.p] run function dke:ra/pfly
# Ultimate v120: estela de cristal y zona de impacto marcada. Forzar: /function dke:force/rain_amethyst
execute if score $rat dke.ra matches 2..21 as @e[type=minecraft:marker,tag=dke.ra.tr] run function dke:ra/trail
execute if score $rat dke.ra matches 2..21 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:vfx/gr_3 {c:"[1.0,0.239,0.812]",s:1.3}
execute if score $rat dke.ra matches 2..21 if score $ra4 dke.ra matches 2 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:vfx/gr_3 {c:"[1.0,0.239,0.812]",s:1.3}
execute if score $rat dke.ra matches 2..21 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run dpbvfx shape glow 1.2 0 [0.506,1.0,0.631] 0,0.2,0
execute if score $rat dke.ra matches 22 run kill @e[type=minecraft:marker,tag=dke.ra.tr]
execute if score $rat dke.ra matches 22 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/land
# avisos (cada 4 ticks): ola 1 circulo r5; olas 2 y 3 dos circulos
execute if score $rat dke.ra matches 22..61 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/circle {r:5,n:40,s:9}
execute if score $rat dke.ra matches 62..121 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/circle {r:5,n:40,s:9}
execute if score $rat dke.ra matches 62..121 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/circle {r:20,n:120,s:3}
execute if score $rat dke.ra matches 122..181 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/circle {r:20,n:120,s:3}
execute if score $rat dke.ra matches 122..181 if score $ra4 dke.ra matches 0 as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/circle {r:35,n:180,s:2}
# golpes al terminar cada aviso
execute if score $rat dke.ra matches 61 run function dke:ra/wave {a:0,b:5,n:6}
execute if score $rat dke.ra matches 121 run function dke:ra/wave {a:5,b:20,n:18}
execute if score $rat dke.ra matches 181 run function dke:ra/wave {a:20,b:35,n:28}
# animacion y vida de las amatistas
scoreboard players add @e[type=minecraft:block_display,tag=dke.ra.s] dke.ra 1
execute as @e[type=minecraft:block_display,tag=dke.ra.s,scores={dke.ra=2}] run data merge entity @s {start_interpolation:0,interpolation_duration:3}
execute as @e[type=minecraft:block_display,tag=dke.ra.s,tag=dke.ra.sp,scores={dke.ra=2}] run data modify entity @s transformation.translation set value [-1f,0f,-1f]
execute as @e[type=minecraft:block_display,tag=dke.ra.s,tag=dke.ra.big,scores={dke.ra=2}] run data modify entity @s transformation.translation set value [-2f,0f,-2f]
kill @e[type=minecraft:block_display,tag=dke.ra.sp,scores={dke.ra=40..}]
execute if score $rat dke.ra matches 190.. run function dke:ra/end
