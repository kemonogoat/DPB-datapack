# Ultimate v103: una sola figura por disparo (triangulo, cuadrado, hexagono). Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v102: figuras triangulo-cuadrado-hexagono con cierre por fotogramas; explosion mas amplia. Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v101: figuras originales con dust de color, girando y cerrandose una a una. Ejecutor: global. Forzar: /function dke:force/blast
# Ultimate v100: BLAST mejorado: sello giratorio que se acumula y se cierra, aliento del dragon por color de ronda, estela del laser e impacto con onda (sonidos nuevos dke:fx.blast.*). Ejecutor: global. Forzar: /function dke:force/blast
# Global, cada tick mientras $act=1. $t = tick del ataque: 1..10 hexagono, 11..20 cuadrado, 21..30 rombo, 31..40 circulo, 41 laser, 42 fin
scoreboard players add $t dke.lzr 1
execute unless entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] run return run function dke:lzr/end
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:lzr/end
# v200: progreso 1..20 de las figuras para la animacion de la esfera (rondas 1-2: 20 ticks; ronda 3: 40 ticks -> $t/2)
scoreboard players operation $bp dke.lzr = $t dke.lzr
execute if score $rep dke.lzr matches 3 run scoreboard players add $bp dke.lzr 1
execute if score $rep dke.lzr matches 3 run scoreboard players operation $bp dke.lzr /= $2 dke.lzr
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 1..20 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:fx/blast
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1..40 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:fx/blast
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 21 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:fx/blast_burst
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:fx/blast_burst
scoreboard players operation $m dke.lzr = $t dke.lzr
scoreboard players operation $m dke.lzr %= $2 dke.lzr
# Ultimate v100: efectos nuevos (sello giratorio, aliento, colapso, estela)
scoreboard players operation $m4 dke.lzr = $t dke.lzr
scoreboard players operation $m4 dke.lzr %= $4 dke.lzr
execute if score $t dke.lzr matches 1 run function dke:lzr/fx_round
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 1..20 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run tp @s ~ ~ ~ ~5 0
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1..40 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run tp @s ~ ~ ~ ~3 0
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 1..20 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:lzr/breath
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1..40 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:lzr/breath
# v73: RONDAS 1 y 2 (rapidas): cada figura 5 ticks (0,25 s), aviso total 1 s; laser en t=21; sin particulas dispersas ni fuego; siguiente ronda en t=26
# Ultimate v103: UNA figura por disparo: ronda 1 triangulo, ronda 2 cuadrado, ronda 3 hexagono; gira y se cierra fotograma a fotograma (cada tick, escala 1 -> 0,75)
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_0 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 2 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_1 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_2 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 4 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_3 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 5 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_4 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 6 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_5 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 7 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_6 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 8 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_7 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 9 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_8 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 10 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_9 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_10 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 12 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_11 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 13 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_12 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 14 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_13 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 15 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_14 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 16 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_15 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 17 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_16 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 18 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_17 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 19 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_18 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 20 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_tri_19 with storage dke:lzr fx
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:0.8}
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.08}
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_0 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 2 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_1 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_2 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 4 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_3 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 5 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_4 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 6 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_5 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 7 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_6 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 8 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_7 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 9 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_8 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 10 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_9 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_10 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 12 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_11 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 13 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_12 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 14 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_13 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 15 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_14 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 16 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_15 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 17 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_16 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 18 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_17 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 19 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_18 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 20 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_sq_19 with storage dke:lzr fx
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.0}
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.35}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_0 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 2 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_1 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_2 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 4 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_3 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 5 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_4 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 6 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_5 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 7 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_6 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 8 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_7 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 9 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_8 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 10 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_9 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_10 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 12 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_11 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 13 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_12 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 14 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_13 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 15 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_14 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 16 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_15 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 17 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_16 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 18 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_17 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 19 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_18 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 20 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_19 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 21 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_20 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 22 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_21 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 23 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_22 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 24 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_23 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 25 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_24 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 26 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_25 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 27 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_26 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 28 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_27 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 29 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_28 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 30 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_29 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 31 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_30 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 32 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_31 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 33 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_32 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 34 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_33 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 35 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_34 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 36 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_35 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 37 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_36 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 38 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_37 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 39 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_38 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 40 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s rotated as @s positioned ~ ~0.3 ~ run function dke:lzr/f_hex_39 with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:0.75}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 21 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.01}
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 17 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 19 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 22 run function dke:lzr/fade {s:0.9}
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 24 run function dke:lzr/fade {s:0.5}
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 21 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/fire
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run playsound dke:blast.explosion hostile @a[distance=..160] ~ ~ ~ 6 1
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run playsound dke:blast.explosion hostile @a[distance=..160] ~ ~ ~ 6 0.88
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 26.. run function dke:lzr/next
# RONDA 3 (lenta, como antes): figuras de 10 ticks (0,5 s), aviso 2 s
# formas (ticks impares de cada medio segundo), de rosa a blanco
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 34 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 37 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 40 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 43 run function dke:lzr/fade {s:1.0}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 45 run function dke:lzr/fade {s:0.65}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 47 run function dke:lzr/fade {s:0.35}
# v70: sonido de un beacon encendido apagandose/destruyendose: empieza con la 1a figura (t=1) y se corta a los 2 s (t=41), justo cuando salta el laser
# laser (un solo instante) y fin
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/fire
# v71: tras el impacto (t=41): conchas rosa/blancas (t=42..48) y fuego 3x3 (t=43)
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 42 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_0
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 43 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_1
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 44 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_2
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 45 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_3
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 46 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_4
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 47 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_5
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 48 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.5 ~ run function dke:lzr/shell_6
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 43 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/fire9
execute if score $t dke.lzr matches 50.. if score $rep dke.lzr matches 3.. run function dke:lzr/end
