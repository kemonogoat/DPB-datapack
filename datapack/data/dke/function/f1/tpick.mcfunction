# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: automatico (torres)
# Ultimate v87-v88: BOLSA SIN REPETICIONES de TORRES (t1..t30 validos). Cada ataque sale UNA sola vez por vuelta; la bolsa solo se rellena cuando ya no queda ningun ataque sin usar que se pueda lanzar ahora.
# Sorteo directo entre los que quedan (antes: tiradas al azar con reintentos, que a veces rellenaban la bolsa antes de tiempo y repetian ataques).
execute if score $cqt dke.f1 matches 1.. run return run function dke:f1/cq_t
scoreboard players set $ti dke.f1 0
function dke:f1/tpick_cnt
# vuelta terminada: se rellena la bolsa (el ultimo ataque sigue sin poder abrir la vuelta nueva)
execute if score $qn dke.f1 matches 0 run function dke:f1/tpick_reset
execute if score $qn dke.f1 matches 0 run function dke:f1/tpick_cnt
# solo es posible el ultimo ataque: se permite repetirlo
execute if score $qn dke.f1 matches 0 run scoreboard players set $ql dke.f1 0
execute if score $qn dke.f1 matches 0 run function dke:f1/tpick_cnt
execute if score $qn dke.f1 matches 0 run return 0
execute if score $qn dke.f1 matches 1 run scoreboard players set $qk dke.f1 1
execute if score $qn dke.f1 matches 2.. store result storage dke:f1 bag.n int 1 run scoreboard players get $qn dke.f1
execute if score $qn dke.f1 matches 2.. run function dke:f1/tpick_rnd with storage dke:f1 bag
# recorre la lista en orden y se queda con el candidato numero k
execute if score $qk dke.f1 matches 1.. unless score $qu1 dke.f1 matches 1.. unless score $ql dke.f1 matches 1 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 1
execute if score $qk dke.f1 matches 1.. unless score $qu2 dke.f1 matches 1.. unless score $ql dke.f1 matches 2 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 2
execute if score $qk dke.f1 matches 1.. unless score $qu3 dke.f1 matches 1.. unless score $ql dke.f1 matches 3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 3
execute if score $qk dke.f1 matches 1.. unless score $qu4 dke.f1 matches 1.. unless score $ql dke.f1 matches 4 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 4
execute if score $qk dke.f1 matches 1.. unless score $qu7 dke.f1 matches 1.. unless score $ql dke.f1 matches 7 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 7
execute if score $qk dke.f1 matches 1.. unless score $qu8 dke.f1 matches 1.. unless score $ql dke.f1 matches 8 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 8
execute if score $qk dke.f1 matches 1.. unless score $qu10 dke.f1 matches 1.. unless score $ql dke.f1 matches 10 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 10
execute if score $qk dke.f1 matches 1.. unless score $qu12 dke.f1 matches 1.. unless score $ql dke.f1 matches 12 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 12
execute if score $qk dke.f1 matches 1.. unless score $qu13 dke.f1 matches 1.. unless score $ql dke.f1 matches 13 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 13
execute if score $qk dke.f1 matches 1.. unless score $qu14 dke.f1 matches 1.. unless score $ql dke.f1 matches 14 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 14
execute if score $qk dke.f1 matches 1.. unless score $qu15 dke.f1 matches 1.. unless score $ql dke.f1 matches 15 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 15
execute if score $qk dke.f1 matches 1.. unless score $qu16 dke.f1 matches 1.. unless score $ql dke.f1 matches 16 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 16
execute if score $qk dke.f1 matches 1.. unless score $qu17 dke.f1 matches 1.. unless score $ql dke.f1 matches 17 if score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 17
execute if score $qk dke.f1 matches 1.. unless score $qu18 dke.f1 matches 1.. unless score $ql dke.f1 matches 18 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 18
execute if score $qk dke.f1 matches 1.. unless score $qu19 dke.f1 matches 1.. unless score $ql dke.f1 matches 19 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 19
execute if score $qk dke.f1 matches 1.. unless score $qu20 dke.f1 matches 1.. unless score $ql dke.f1 matches 20 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 20
execute if score $qk dke.f1 matches 1.. unless score $qu21 dke.f1 matches 1.. unless score $ql dke.f1 matches 21 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 21
execute if score $qk dke.f1 matches 1.. unless score $qu22 dke.f1 matches 1.. unless score $ql dke.f1 matches 22 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 22
execute if score $qk dke.f1 matches 1.. unless score $qu23 dke.f1 matches 1.. unless score $ql dke.f1 matches 23 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 23
execute if score $qk dke.f1 matches 1.. unless score $qu24 dke.f1 matches 1.. unless score $ql dke.f1 matches 24 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 24
execute if score $qk dke.f1 matches 1.. unless score $qu25 dke.f1 matches 1.. unless score $ql dke.f1 matches 25 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 25
execute if score $qk dke.f1 matches 1.. unless score $qu26 dke.f1 matches 1.. unless score $ql dke.f1 matches 26 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 26
execute if score $qk dke.f1 matches 1.. unless score $qu27 dke.f1 matches 1.. unless score $ql dke.f1 matches 27 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 27
execute if score $qk dke.f1 matches 1.. unless score $qu28 dke.f1 matches 1.. unless score $ql dke.f1 matches 28 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 28
execute if score $qk dke.f1 matches 1.. unless score $qu29 dke.f1 matches 1.. unless score $ql dke.f1 matches 29 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 29
execute if score $qk dke.f1 matches 1.. unless score $qu30 dke.f1 matches 1.. unless score $ql dke.f1 matches 30 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 30
execute if score $qk dke.f1 matches 1.. unless score $qu31 dke.f1 matches 1.. unless score $ql dke.f1 matches 31 unless score $p1s dke.compat matches 1..3 run scoreboard players remove $qk dke.f1 1
execute if score $qk dke.f1 matches 0 if score $ti dke.f1 matches 0 run scoreboard players set $ti dke.f1 31
scoreboard players operation $qr dke.f1 = $ti dke.f1
execute if score $ti dke.f1 matches 1.. run function dke:f1/tpick_take
