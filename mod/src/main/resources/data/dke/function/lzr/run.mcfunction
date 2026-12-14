# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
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
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 21 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:lzr/v_burst
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark,limit=1] at @s rotated ~ 0 positioned ^ ^1 ^-6 run function dke:lzr/v_burst
scoreboard players operation $m dke.lzr = $t dke.lzr
scoreboard players operation $m dke.lzr %= $2 dke.lzr
# Ultimate v100: efectos nuevos (sello giratorio, aliento, colapso, estela)
scoreboard players operation $m4 dke.lzr = $t dke.lzr
scoreboard players operation $m4 dke.lzr %= $4 dke.lzr
execute if score $t dke.lzr matches 1 run function dke:lzr/fx_round
# DPB mod 1.0.23: sello del suelo (VFX SEAL: triangulo R15 / cuadrado lado 18 / hexagono R12 que gira y se cierra) y carga en la boca (VFX ORB) en vez de las particulas. Ejecutor: zona / dragon. Forzar: /dpb attack blast
execute if score $t dke.lzr matches 1 run function dke:lzr/v_seal
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 1..20 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run tp @s ~ ~ ~ ~5 0
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1..40 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run tp @s ~ ~ ~ ~3 0
# v73: RONDAS 1 y 2 (rapidas): cada figura 5 ticks (0,25 s), aviso total 1 s; laser en t=21; sin particulas dispersas ni fuego; siguiente ronda en t=26
# Ultimate v103: UNA figura por disparo: ronda 1 triangulo, ronda 2 cuadrado, ronda 3 hexagono; gira y se cierra fotograma a fotograma (cada tick, escala 1 -> 0,75)
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:0.8}
execute if score $rep dke.lzr matches 1 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.08}
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.0}
execute if score $rep dke.lzr matches 2 if score $t dke.lzr matches 11 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.35}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:0.75}
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 21 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/seal_snd {k:1.01}
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 17 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 19 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 21 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/fire
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run playsound dke:blast.explosion hostile @a[distance=..160] ~ ~ ~ 6 1
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run playsound dke:blast.explosion hostile @a[distance=..160] ~ ~ ~ 6 0.88
execute if score $rep dke.lzr matches ..2 if score $t dke.lzr matches 26.. run function dke:lzr/next
# RONDA 3 (lenta, como antes): figuras de 10 ticks (0,5 s), aviso 2 s
# formas (ticks impares de cada medio segundo), de rosa a blanco
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 34 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 37 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 40 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s positioned ~ ~0.4 ~ run function dke:lzr/collapse with storage dke:lzr fx
# v70: sonido de un beacon encendido apagandose/destruyendose: empieza con la 1a figura (t=1) y se corta a los 2 s (t=41), justo cuando salta el laser
# laser (un solo instante) y fin
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 41 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:lzr/fire
# v71: tras el impacto (t=41): conchas rosa/blancas (t=42..48) y fuego 3x3 (t=43)
# DPB mod 1.0.23: chispas rosas y blancas despedidas por la explosion (VFX sparks) en vez de las 7 conchas de particulas. Ejecutor: zona. Forzar: /dpb attack blast
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 42 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run dpbvfx sparks ~ ~0.6 ~ FFA62E 40 0.9 30
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 42 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run dpbvfx sparks ~ ~0.6 ~ 77BEFF 24 1.1 24
execute if score $rep dke.lzr matches 3 if score $t dke.lzr matches 43 as @e[type=minecraft:marker,tag=dke.lzr.zone] at @s run function dke:lzr/fire9
execute if score $t dke.lzr matches 50.. if score $rep dke.lzr matches 3.. run function dke:lzr/end
