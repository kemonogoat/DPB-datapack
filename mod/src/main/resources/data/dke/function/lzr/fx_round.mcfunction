# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: anade hx (color hex de la ronda para los VFX: collapse y laser). Ejecutor: global. Forzar: /dpb attack blast
# Ultimate v105: el hexagono (ronda 3, ultima figura) es BLANCO. Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v103: $(col) = color de la figura de cada ronda (1 triangulo rosa, 2 cuadrado morado, 3 hexagono fuego); cambiar aqui [r,g,b]. Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v101: colores (dust) de las 4 figuras por ronda: c1 hexagono, c2 cuadrado, c3 rombo, c4 circulo (r1 rosa a blanco como el original, r2 morado, r3 fuego). Cambiar aqui los colores [r,g,b]. Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v100: inicio de cada ronda: elige la particula/color (1 blanco, 2 morado, 3 fuego) y suena el zumbido de carga (dke:fx.blast.hum, 3 variantes), mas intenso por ronda. Ejecutor: global (t=1 de cada ronda). Forzar: /function dke:force/blast
execute if score $rep dke.lzr matches 1 run data modify storage dke:lzr fx set value {hx:"FFA62E",col:"[1.0,0.651,0.18]",c:"minecraft:end_rod",fc:"[0.467,0.745,1.0]",fs:1.0,c1:"[1.0,0.651,0.18]",c2:"[1.0,0.651,0.18]",c3:"[0.467,0.745,1.0]",c4:"[0.467,0.745,1.0]"}
execute if score $rep dke.lzr matches 2 run data modify storage dke:lzr fx set value {hx:"FFA62E",col:"[1.0,0.651,0.18]",c:"minecraft:end_rod",fc:"[1.0,0.651,0.18]",fs:1.0,c1:"[1.0,0.651,0.18]",c2:"[1.0,0.651,0.18]",c3:"[1.0,0.651,0.18]",c4:"[0.467,0.745,1.0]"}
execute if score $rep dke.lzr matches 3 run data modify storage dke:lzr fx set value {hx:"FF7A30",col:"[0.467,0.745,1.0]",c:"minecraft:flame",fc:"[1.0,0.35,0.1]",fs:1.0,c1:"[1.0,0.15,0.05]",c2:"[1.0,0.4,0.1]",c3:"[1.0,0.65,0.2]",c4:"[1.0,0.9,0.6]"}
execute if score $rep dke.lzr matches 1 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run playsound dke:fx.blast.hum hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.0
execute if score $rep dke.lzr matches 2 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run playsound dke:fx.blast.hum hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4.5 1.12
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run playsound dke:fx.blast.hum hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s run playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
