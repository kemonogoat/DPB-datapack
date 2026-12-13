# DPB mod 1.0.51: a9 (sonic boom x3) vuelve a la bolsa: llevaba fuera desde v87 y nunca salia / ejecutor: dragon / forzar: /dpb attack cp/a9
# DPB mod 1.0.41: ataques 33-39 de la Chaos Prison (Java PrisonAttacks: spell, sweep, fireballs, thunder, missiles, amethysts, lasers) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a33..a39
# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v199: la bolsa del dragon (a1-a25) no se rellena mientras falten a11/a13 que solo esperan a las torres (f1/pick_wait). Ejecutor: dragon. Forzar: automatico en Chaos Prison
# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Ejecutor: dragon. Forzar: automatico
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: automatico en Chaos Prison
# Ultimate v87-v88: BOLSA SIN REPETICIONES de DRAGON (a1..a19, sin el 9). Cada ataque sale UNA sola vez por vuelta; la bolsa solo se rellena cuando ya no queda ningun ataque sin usar que se pueda lanzar ahora.
# Sorteo directo entre los que quedan (antes: tiradas al azar con reintentos, que a veces rellenaban la bolsa antes de tiempo y repetian ataques).
execute if score $cqa dke.f1 matches 1.. run return run function dke:f1/cq_a
scoreboard players set $i dke.f1 0
scoreboard players set $wbig dke.f1 0
function dke:f1/pick_cnt
# Ultimate v199: si solo quedan a11/a13 sin usar y una torre esta atacando, se espera (las torres no empiezan otro ataque, $wbig) en vez de rellenar la bolsa sin ellos
execute if score $pn dke.f1 matches 0 run function dke:f1/pick_wait
execute if score $pn dke.f1 matches 0 if score $wbig dke.f1 matches 1 run return 0
# vuelta terminada: se rellena la bolsa (el ultimo ataque sigue sin poder abrir la vuelta nueva)
execute if score $pn dke.f1 matches 0 run function dke:f1/pick_reset
execute if score $pn dke.f1 matches 0 run function dke:f1/pick_cnt
# solo es posible el ultimo ataque: se permite repetirlo
execute if score $pn dke.f1 matches 0 run scoreboard players set $pl dke.f1 0
execute if score $pn dke.f1 matches 0 run function dke:f1/pick_cnt
execute if score $pn dke.f1 matches 0 run return 0
execute if score $pn dke.f1 matches 1 run scoreboard players set $pk dke.f1 1
execute if score $pn dke.f1 matches 2.. store result storage dke:f1 bag.n int 1 run scoreboard players get $pn dke.f1
execute if score $pn dke.f1 matches 2.. run function dke:f1/pick_rnd with storage dke:f1 bag
# recorre la lista en orden y se queda con el candidato numero k
execute if score $pk dke.f1 matches 1.. unless score $pu1 dke.f1 matches 1.. unless score $pl dke.f1 matches 1 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 1
execute if score $pk dke.f1 matches 1.. unless score $pu2 dke.f1 matches 1.. unless score $pl dke.f1 matches 2 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 2
execute if score $pk dke.f1 matches 1.. unless score $pu3 dke.f1 matches 1.. unless score $pl dke.f1 matches 3 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 3
execute if score $pk dke.f1 matches 1.. unless score $pu4 dke.f1 matches 1.. unless score $pl dke.f1 matches 4 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 4
execute if score $pk dke.f1 matches 1.. unless score $pu5 dke.f1 matches 1.. unless score $pl dke.f1 matches 5 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 5
execute if score $pk dke.f1 matches 1.. unless score $pu6 dke.f1 matches 1.. unless score $pl dke.f1 matches 6 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 6
execute if score $pk dke.f1 matches 1.. unless score $pu7 dke.f1 matches 1.. unless score $pl dke.f1 matches 7 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 7
execute if score $pk dke.f1 matches 1.. unless score $pu8 dke.f1 matches 1.. unless score $pl dke.f1 matches 8 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 8
execute if score $pk dke.f1 matches 1.. unless score $pu9 dke.f1 matches 1.. unless score $pl dke.f1 matches 9 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 9
execute if score $pk dke.f1 matches 1.. unless score $pu10 dke.f1 matches 1.. unless score $pl dke.f1 matches 10 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 10
execute if score $pk dke.f1 matches 1.. unless score $pu11 dke.f1 matches 1.. unless score $pl dke.f1 matches 11 unless score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 11
execute if score $pk dke.f1 matches 1.. unless score $pu12 dke.f1 matches 1.. unless score $pl dke.f1 matches 12 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 12
execute if score $pk dke.f1 matches 1.. unless score $pu13 dke.f1 matches 1.. unless score $pl dke.f1 matches 13 unless score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 13
execute if score $pk dke.f1 matches 1.. unless score $pu14 dke.f1 matches 1.. unless score $pl dke.f1 matches 14 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 14
execute if score $pk dke.f1 matches 1.. unless score $pu15 dke.f1 matches 1.. unless score $pl dke.f1 matches 15 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 15
execute if score $pk dke.f1 matches 1.. unless score $pu16 dke.f1 matches 1.. unless score $pl dke.f1 matches 16 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 16
execute if score $pk dke.f1 matches 1.. unless score $pu17 dke.f1 matches 1.. unless score $pl dke.f1 matches 17 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 17
execute if score $pk dke.f1 matches 1.. unless score $pu19 dke.f1 matches 1.. unless score $pl dke.f1 matches 19 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 19
execute if score $pk dke.f1 matches 1.. unless score $pu20 dke.f1 matches 1.. unless score $pl dke.f1 matches 20 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 20
execute if score $pk dke.f1 matches 1.. unless score $pu21 dke.f1 matches 1.. unless score $pl dke.f1 matches 21 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 21
execute if score $pk dke.f1 matches 1.. unless score $pu22 dke.f1 matches 1.. unless score $pl dke.f1 matches 22 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 22
execute if score $pk dke.f1 matches 1.. unless score $pu23 dke.f1 matches 1.. unless score $pl dke.f1 matches 23 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 23
execute if score $pk dke.f1 matches 1.. unless score $pu25 dke.f1 matches 1.. unless score $pl dke.f1 matches 25 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 25
execute if score $pk dke.f1 matches 1.. unless score $pu26 dke.f1 matches 1.. unless score $pl dke.f1 matches 26 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 26
execute if score $pk dke.f1 matches 1.. unless score $pu27 dke.f1 matches 1.. unless score $pl dke.f1 matches 27 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 27
execute if score $pk dke.f1 matches 1.. unless score $pu28 dke.f1 matches 1.. unless score $pl dke.f1 matches 28 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 28
execute if score $pk dke.f1 matches 1.. unless score $pu29 dke.f1 matches 1.. unless score $pl dke.f1 matches 29 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 29
execute if score $pk dke.f1 matches 1.. unless score $pu30 dke.f1 matches 1.. unless score $pl dke.f1 matches 30 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 30
execute if score $pk dke.f1 matches 1.. unless score $pu31 dke.f1 matches 1.. unless score $pl dke.f1 matches 31 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 31
execute if score $pk dke.f1 matches 1.. unless score $pu32 dke.f1 matches 1.. unless score $pl dke.f1 matches 32 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 32
execute if score $pk dke.f1 matches 1.. unless score $pu33 dke.f1 matches 1.. unless score $pl dke.f1 matches 33 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 33
execute if score $pk dke.f1 matches 1.. unless score $pu34 dke.f1 matches 1.. unless score $pl dke.f1 matches 34 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 34
execute if score $pk dke.f1 matches 1.. unless score $pu35 dke.f1 matches 1.. unless score $pl dke.f1 matches 35 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 35
execute if score $pk dke.f1 matches 1.. unless score $pu36 dke.f1 matches 1.. unless score $pl dke.f1 matches 36 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 36
execute if score $pk dke.f1 matches 1.. unless score $pu37 dke.f1 matches 1.. unless score $pl dke.f1 matches 37 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 37
execute if score $pk dke.f1 matches 1.. unless score $pu38 dke.f1 matches 1.. unless score $pl dke.f1 matches 38 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 38
execute if score $pk dke.f1 matches 1.. unless score $pu39 dke.f1 matches 1.. unless score $pl dke.f1 matches 39 run scoreboard players remove $pk dke.f1 1
execute if score $pk dke.f1 matches 0 if score $i dke.f1 matches 0 run scoreboard players set $i dke.f1 39
scoreboard players operation $pr dke.f1 = $i dke.f1
execute if score $i dke.f1 matches 1.. run function dke:f1/pick_take
