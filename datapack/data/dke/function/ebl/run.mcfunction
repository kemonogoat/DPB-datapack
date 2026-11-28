# Ultimate v145: espada bloqueada: su marcador (dke.ebl.m1/m2/m3) no hace tajo, estela ni dano; en su lugar ebl/blk_l / blk_r (animacion de bloqueo). Ejecutor: global. Forzar: /function dke:force/ender_blade
# Ultimate v143: QTE de bloqueo (espadas 49/69/89, hacha 149) y hacha bloqueada que sube, cae y se puede lanzar (x_start). Ejecutor: global. Forzar: /function dke:force/ender_blade
# Ultimate v107: avisos sonoros antes de los 3 tajos. Ejecutor: global. Forzar: /function dke:force/ender_blade
# Ultimate v106: ENDER BLADE mejorado: anillo de aviso que se cierra (ring_*), estela por fotogramas (tr_*), carga (axe_chg) e impacto (slam_fx) del hacha, sonidos fx.ebl.* (warn, swing, charge, slam). Ejecutor: global. Forzar: /function dke:force/ender_blade
# Global, cada tick con $act=1. $t = tick del ataque: 1..60 marca en el suelo; avisos en 36/44/52 (0,4 s entre si); tajo 1 (IZQ) 60..69; tajo 2 (DER) 80..89; tajo 3 (IZQ) 100..109 (v125: 0,5 s de espera entre tajos); hacha 120 (aparece) / 160 (impacto, 2 s despues) / fin 301 (v123: sin tajos verticales).
scoreboard players add $t dke.ebl 1
execute unless entity @e[type=minecraft:marker,tag=dke.ebl.c,limit=1] run return run function dke:ebl/end
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:ebl/end
scoreboard players operation $m dke.ebl = $t dke.ebl
scoreboard players operation $m dke.ebl %= $2 dke.ebl
# Ultimate v143: QTE de clic izquierdo 0,5 s antes de cada tajo (49/69/89) y, con las 3 espadas bloqueadas, del hacha (149). Interruptor $qte dke.compat (1 si, 0 no). Bloqueo: tags dke.ebl.b1/b2/b3 + chispas en 60/80/100.
execute if score $t dke.ebl matches 49 if score $qte dke.compat matches 1 as @a[tag=dke.ebl.t,gamemode=!spectator] run function dke:qte/play {id:"dke_ebl_s"}
execute if score $t dke.ebl matches 69 if score $qte dke.compat matches 1 as @a[tag=dke.ebl.t,gamemode=!spectator] run function dke:qte/play {id:"dke_ebl_s"}
execute if score $t dke.ebl matches 89 if score $qte dke.compat matches 1 as @a[tag=dke.ebl.t,gamemode=!spectator] run function dke:qte/play {id:"dke_ebl_s"}
execute if score $t dke.ebl matches 149 if score $qte dke.compat matches 1 as @a[tag=dke.ebl.t,gamemode=!spectator,scores={dke.eblq=3..}] run function dke:qte/play {id:"dke_ebl_a"}
execute if score $t dke.ebl matches 60 as @a[tag=dke.ebl.t,tag=dke.ebl.b1] at @s run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 80 as @a[tag=dke.ebl.t,tag=dke.ebl.b2] at @s run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 100 as @a[tag=dke.ebl.t,tag=dke.ebl.b3] at @s run function dke:ebl/parry_fx
# 1. marca en el suelo 3 s (cada 2 ticks)
# Ultimate v106: anillo de aviso que gira y se cierra hacia el jugador hasta el tajo (dke:ebl/ring_0..19)
execute if score $t dke.ebl matches 1 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 3 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 5 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 7 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 9 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 11 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 13 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 15 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 17 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 19 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 21 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 23 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_1 with storage dke:ebl fx
execute if score $t dke.ebl matches 25 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_2 with storage dke:ebl fx
execute if score $t dke.ebl matches 27 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_3 with storage dke:ebl fx
execute if score $t dke.ebl matches 29 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_4 with storage dke:ebl fx
execute if score $t dke.ebl matches 31 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 33 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_6 with storage dke:ebl fx
execute if score $t dke.ebl matches 35 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_7 with storage dke:ebl fx
execute if score $t dke.ebl matches 37 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_8 with storage dke:ebl fx
execute if score $t dke.ebl matches 39 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_9 with storage dke:ebl fx
execute if score $t dke.ebl matches 41 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_10 with storage dke:ebl fx
execute if score $t dke.ebl matches 43 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_11 with storage dke:ebl fx
execute if score $t dke.ebl matches 45 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_12 with storage dke:ebl fx
execute if score $t dke.ebl matches 47 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_13 with storage dke:ebl fx
execute if score $t dke.ebl matches 49 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_14 with storage dke:ebl fx
execute if score $t dke.ebl matches 51 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_15 with storage dke:ebl fx
execute if score $t dke.ebl matches 53 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_16 with storage dke:ebl fx
execute if score $t dke.ebl matches 55 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_17 with storage dke:ebl fx
execute if score $t dke.ebl matches 57 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_18 with storage dke:ebl fx
execute if score $t dke.ebl matches 59 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_19 with storage dke:ebl fx
# 2. tres avisos con 0,4 s de intervalo (el ultimo, 0,4 s antes del primer tajo)
execute if score $t dke.ebl matches 36 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w1
execute if score $t dke.ebl matches 44 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w2
execute if score $t dke.ebl matches 52 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w3
# Ultimate v107: 3 avisos tambien antes del tajo 2 (66/71/76, tajo en 80) y del tajo 3 (86/91/96, tajo en 100)
execute if score $t dke.ebl matches 66 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w1
execute if score $t dke.ebl matches 71 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w2
execute if score $t dke.ebl matches 76 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w3
execute if score $t dke.ebl matches 86 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w1
execute if score $t dke.ebl matches 91 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w2
execute if score $t dke.ebl matches 96 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run function dke:ebl/snd_w3
# v109: tajos 2 y 3 re-centrados: C sigue al jugador (en sus pies) hasta 4 ticks antes del tajo, con marca en el suelo y 3 avisos (0,4 s) por tajo (v125: ventanas 70..79 y 90..99)
execute if score $t dke.ebl matches 1..59 run function dke:ebl/follow
execute if score $t dke.ebl matches 70..79 run function dke:ebl/follow
execute if score $t dke.ebl matches 90..99 run function dke:ebl/follow
execute if score $t dke.ebl matches 71 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 73 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 75 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_10 with storage dke:ebl fx
execute if score $t dke.ebl matches 77 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_14 with storage dke:ebl fx
execute if score $t dke.ebl matches 79 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_19 with storage dke:ebl fx
execute if score $t dke.ebl matches 91 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 93 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 95 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_10 with storage dke:ebl fx
execute if score $t dke.ebl matches 97 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_14 with storage dke:ebl fx
execute if score $t dke.ebl matches 99 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/ring_19 with storage dke:ebl fx
# v120: salto elevado II durante 2 s (40 ticks) justo ANTES de cada tajo horizontal (ticks 20-59, 50-89, 80-119; los tajos salen en 60, 90 y 120). Sustituye al salto de 10 s de v109. (v125: tajos en 60, 80 y 100 -> salto en los ticks 20, 40 y 60)
execute if score $t dke.ebl matches 20 run effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:jump_boost 2 1 true
execute if score $t dke.ebl matches 40 run effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:jump_boost 2 1 true
execute if score $t dke.ebl matches 60 run effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:jump_boost 2 1 true
# v112: rayo visual del dragon hacia cada espada al aparecer (sin dano)
execute if score $t dke.ebl matches 60..62 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/beam
execute if score $t dke.ebl matches 80..82 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/beam
execute if score $t dke.ebl matches 100..102 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/beam
# 3. tres tajos de 0,5 s (10 ticks) con 1 s de espera entre ellos; el lado alterna IZQ / DER / IZQ; solo el primero tiene aviso
# v113: sonido del tajo al aparecer cada espada (oido por cada jugador junto a su propia espada)
execute if score $t dke.ebl matches 60 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword1 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 60 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:fx.ebl.swing hostile @s ~ ~ ~ 2.5 1.0
execute if score $t dke.ebl matches 60 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword1 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 80 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword2 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 80 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:fx.ebl.swing hostile @s ~ ~ ~ 2.5 1.08
execute if score $t dke.ebl matches 80 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword2 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 100 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:fx.ebl.swing hostile @s ~ ~ ~ 2.5 0.94
execute if score $t dke.ebl matches 100 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword3 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 100 as @a[tag=dke.ebl.t,gamemode=!spectator] at @s run playsound dke:ebl.sword3 hostile @s ~ ~ ~ 2.8 1
execute if score $t dke.ebl matches 80 run tag @e[tag=dke.eb.hit] remove dke.eb.hit
execute if score $t dke.ebl matches 100 run tag @e[tag=dke.eb.hit] remove dke.eb.hit
# Ultimate v106: estela del tajo por fotogramas (cada tick): barrido con punta brillante y luego se apaga
execute if score $t dke.ebl matches 60 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 61 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_1 with storage dke:ebl fx
execute if score $t dke.ebl matches 62 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_2 with storage dke:ebl fx
execute if score $t dke.ebl matches 63 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_3 with storage dke:ebl fx
execute if score $t dke.ebl matches 64 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_4 with storage dke:ebl fx
execute if score $t dke.ebl matches 65 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 66 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_6 with storage dke:ebl fx
execute if score $t dke.ebl matches 67 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_7 with storage dke:ebl fx
execute if score $t dke.ebl matches 68 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_8 with storage dke:ebl fx
execute if score $t dke.ebl matches 69 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_9 with storage dke:ebl fx
execute if score $t dke.ebl matches 60..69 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s run function dke:ebl/hit_l
execute if score $t dke.ebl matches 60 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/sword_l
execute if score $t dke.ebl matches 60 as @e[type=minecraft:marker,tag=dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/blk_l
# Ultimate v106: estela del tajo por fotogramas (cada tick): barrido con punta brillante y luego se apaga
execute if score $t dke.ebl matches 80 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 81 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_1 with storage dke:ebl fx
execute if score $t dke.ebl matches 82 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_2 with storage dke:ebl fx
execute if score $t dke.ebl matches 83 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_3 with storage dke:ebl fx
execute if score $t dke.ebl matches 84 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_4 with storage dke:ebl fx
execute if score $t dke.ebl matches 85 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 86 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_6 with storage dke:ebl fx
execute if score $t dke.ebl matches 87 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_7 with storage dke:ebl fx
execute if score $t dke.ebl matches 88 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_8 with storage dke:ebl fx
execute if score $t dke.ebl matches 89 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/tr_r_9 with storage dke:ebl fx
execute if score $t dke.ebl matches 80..89 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s run function dke:ebl/hit_r
execute if score $t dke.ebl matches 80 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/sword_r
execute if score $t dke.ebl matches 80 as @e[type=minecraft:marker,tag=dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/blk_r
# Ultimate v106: estela del tajo por fotogramas (cada tick): barrido con punta brillante y luego se apaga
execute if score $t dke.ebl matches 100 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 101 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_1 with storage dke:ebl fx
execute if score $t dke.ebl matches 102 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_2 with storage dke:ebl fx
execute if score $t dke.ebl matches 103 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_3 with storage dke:ebl fx
execute if score $t dke.ebl matches 104 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_4 with storage dke:ebl fx
execute if score $t dke.ebl matches 105 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 106 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_6 with storage dke:ebl fx
execute if score $t dke.ebl matches 107 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_7 with storage dke:ebl fx
execute if score $t dke.ebl matches 108 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_8 with storage dke:ebl fx
execute if score $t dke.ebl matches 109 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/tr_l_9 with storage dke:ebl fx
execute if score $t dke.ebl matches 100..109 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s run function dke:ebl/hit_l
execute if score $t dke.ebl matches 100 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/sword_l
execute if score $t dke.ebl matches 100 as @e[type=minecraft:marker,tag=dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/blk_l
# v125 HACHA: 120 aparece levantada y FIJA en el sitio del jugador en ese instante (0,5 s despues de que desaparezca el 3.er tajo) con el warden cargando el sonic boom; 160 impacta (2 s despues; creeper cargado + onda TE que sigue el relieve + trueno) y se dibuja SOLO 160-163 la hacha clavada con estela; 164-290 frame final (hacha sin estela + grietas); fin 301. (v123: 140/190/331)
execute if score $t dke.ebl matches 120 run function dke:ebl/follow
execute if score $t dke.ebl matches 120 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/axe_warn
execute if score $t dke.ebl matches 120 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/axe_a
# Ultimate v106: carga del hacha: color del anillo -> ac, anillo que se cierra bajo el hacha + particulas que convergen
execute if score $t dke.ebl matches 120 run data modify storage dke:ebl fx.rc set from storage dke:ebl fx.ac
execute if score $t dke.ebl matches 121..159 if score $m dke.ebl matches 1 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s run function dke:ebl/axe_chg
execute if score $t dke.ebl matches 121 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_0 with storage dke:ebl fx
execute if score $t dke.ebl matches 123 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_1 with storage dke:ebl fx
execute if score $t dke.ebl matches 125 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_2 with storage dke:ebl fx
execute if score $t dke.ebl matches 127 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_3 with storage dke:ebl fx
execute if score $t dke.ebl matches 129 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_4 with storage dke:ebl fx
execute if score $t dke.ebl matches 131 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_5 with storage dke:ebl fx
execute if score $t dke.ebl matches 133 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_6 with storage dke:ebl fx
execute if score $t dke.ebl matches 135 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_7 with storage dke:ebl fx
execute if score $t dke.ebl matches 137 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_8 with storage dke:ebl fx
execute if score $t dke.ebl matches 139 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_9 with storage dke:ebl fx
execute if score $t dke.ebl matches 141 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_10 with storage dke:ebl fx
execute if score $t dke.ebl matches 143 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_11 with storage dke:ebl fx
execute if score $t dke.ebl matches 145 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_12 with storage dke:ebl fx
execute if score $t dke.ebl matches 147 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_13 with storage dke:ebl fx
execute if score $t dke.ebl matches 149 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_14 with storage dke:ebl fx
execute if score $t dke.ebl matches 151 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_15 with storage dke:ebl fx
execute if score $t dke.ebl matches 153 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_16 with storage dke:ebl fx
execute if score $t dke.ebl matches 155 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_17 with storage dke:ebl fx
execute if score $t dke.ebl matches 157 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_18 with storage dke:ebl fx
execute if score $t dke.ebl matches 159 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned over motion_blocking run function dke:ebl/ring_19 with storage dke:ebl fx
execute if score $t dke.ebl matches 150 run effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:jump_boost 5 1 true
execute if score $t dke.ebl matches 160 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/axe_hit
execute if score $t dke.ebl matches 160 as @e[type=minecraft:marker,tag=dke.ebl.cb] at @s run function dke:ebl/x_start
# Ultimate v147: volcan de particulas en el impacto del hacha (no en la bloqueada)
execute if score $t dke.ebl matches 160..180 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/vol
execute if score $t dke.ebl matches 160 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/slam_fx
execute if score $t dke.ebl matches 160..163 if score $m dke.ebl matches 0 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/axe_b
# frame final cada 4 ticks (t%4=2 -> $mc=t%20 en 2,6,10,14,18)
execute if score $t dke.ebl matches 164..290 run scoreboard players operation $mc dke.vrt = $t dke.ebl
execute if score $t dke.ebl matches 164..290 run scoreboard players operation $mc dke.vrt %= $20 dke.vrt
execute if score $t dke.ebl matches 164..290 if score $mc dke.vrt matches 2 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/frame3
execute if score $t dke.ebl matches 164..290 if score $mc dke.vrt matches 6 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/frame3
execute if score $t dke.ebl matches 164..290 if score $mc dke.vrt matches 10 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/frame3
execute if score $t dke.ebl matches 164..290 if score $mc dke.vrt matches 14 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/frame3
execute if score $t dke.ebl matches 164..290 if score $mc dke.vrt matches 18 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run function dke:ebl/frame3
# particulas convergentes de VIRTUE (anillos que se cierran, ciclo 20 ticks) en el impacto durante 7 s (190-330) y flash cada 0,33 s
execute if score $t dke.ebl matches 160..300 run scoreboard players operation $mc dke.vrt = $t dke.ebl
execute if score $t dke.ebl matches 160..300 run scoreboard players operation $mc dke.vrt %= $20 dke.vrt
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_0
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_1
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 2 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_2
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 3 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_3
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 4 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_4
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 5 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_5
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 6 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_6
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 7 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_7
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 8 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_8
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 9 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_9
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 10 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_10
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 11 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_11
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 12 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_12
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 13 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_13
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 14 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_14
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 15 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_15
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 16 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_16
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 17 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_17
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 18 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_18
execute if score $t dke.ebl matches 160..300 if score $mc dke.vrt matches 19 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s rotated 0 90 positioned ~ ~1 ~ run function dke:vrt/conv_19
execute if score $t dke.ebl matches 160 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 167 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 173 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 180 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 187 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 193 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 200 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 207 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 213 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 220 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 227 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 233 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 240 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 247 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 253 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 260 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 267 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 273 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 280 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 287 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 293 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 300 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.cb] at @s run particle minecraft:flash ~ ~0.5 ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $t dke.ebl matches 301.. run function dke:ebl/end
