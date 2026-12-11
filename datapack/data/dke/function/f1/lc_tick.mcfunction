# Ultimate v98: cada tick del laser: la direccion horizontal ya no sigue al jugador (se fija en lc_fire con su ultima posicion antes de subir); sube de 90 (abajo) a -10 en 100 ticks. Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
# angulo vertical: 900 - 10 * (tick - 21)
scoreboard players operation $lcp dke.f1 = $tt dke.f1
scoreboard players remove $lcp dke.f1 21
scoreboard players operation $lcp dke.f1 *= $-10 dke.f1
scoreboard players add $lcp dke.f1 900
execute store result score $lcy dke.f1 run data get entity @e[type=minecraft:marker,tag=dke.f1lr,limit=1] Rotation[0] 10
execute store result storage dke:f1 lc.y float 0.1 run scoreboard players get $lcy dke.f1
execute store result storage dke:f1 lc.p float 0.1 run scoreboard players get $lcp dke.f1
execute as @e[type=minecraft:marker,tag=dke.f1lr,limit=1] run function dke:f1/lc_rot with storage dke:f1 lc
# DPB mod 1.0.17: LASER DE BARRIDO con el mod (magenta, como el DEATHSTRIKE, con impacto pixelado en el suelo); al salir de la isla se desvanece y el ataque acaba (no sigue subiendo hacia el cielo)
execute as @e[type=minecraft:marker,tag=dke.f1lr,limit=1] at @s rotated as @s positioned ^ ^ ^1.5 run function dke:f1/lc_beam
execute if score $lcx dke.f1 matches 14.. run scoreboard players set $tt dke.f1 120
