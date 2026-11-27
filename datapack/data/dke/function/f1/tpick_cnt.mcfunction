# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: automatico (torres)
# Ultimate v87-v88: cuenta en $qn los ataques de TORRES (t1..t30 validos) que aun no salieron en la vuelta, no son el ultimo y son validos ahora
scoreboard players set $qn dke.f1 0
execute unless score $qu1 dke.f1 matches 1.. unless score $ql dke.f1 matches 1 run scoreboard players add $qn dke.f1 1
execute unless score $qu2 dke.f1 matches 1.. unless score $ql dke.f1 matches 2 run scoreboard players add $qn dke.f1 1
execute unless score $qu3 dke.f1 matches 1.. unless score $ql dke.f1 matches 3 run scoreboard players add $qn dke.f1 1
execute unless score $qu4 dke.f1 matches 1.. unless score $ql dke.f1 matches 4 run scoreboard players add $qn dke.f1 1
execute unless score $qu7 dke.f1 matches 1.. unless score $ql dke.f1 matches 7 run scoreboard players add $qn dke.f1 1
execute unless score $qu8 dke.f1 matches 1.. unless score $ql dke.f1 matches 8 run scoreboard players add $qn dke.f1 1
execute unless score $qu10 dke.f1 matches 1.. unless score $ql dke.f1 matches 10 run scoreboard players add $qn dke.f1 1
execute unless score $qu12 dke.f1 matches 1.. unless score $ql dke.f1 matches 12 run scoreboard players add $qn dke.f1 1
execute unless score $qu13 dke.f1 matches 1.. unless score $ql dke.f1 matches 13 run scoreboard players add $qn dke.f1 1
execute unless score $qu14 dke.f1 matches 1.. unless score $ql dke.f1 matches 14 run scoreboard players add $qn dke.f1 1
execute unless score $qu15 dke.f1 matches 1.. unless score $ql dke.f1 matches 15 run scoreboard players add $qn dke.f1 1
execute unless score $qu16 dke.f1 matches 1.. unless score $ql dke.f1 matches 16 run scoreboard players add $qn dke.f1 1
execute unless score $qu17 dke.f1 matches 1.. unless score $ql dke.f1 matches 17 if score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu18 dke.f1 matches 1.. unless score $ql dke.f1 matches 18 run scoreboard players add $qn dke.f1 1
execute unless score $qu19 dke.f1 matches 1.. unless score $ql dke.f1 matches 19 run scoreboard players add $qn dke.f1 1
execute unless score $qu20 dke.f1 matches 1.. unless score $ql dke.f1 matches 20 run scoreboard players add $qn dke.f1 1
execute unless score $qu21 dke.f1 matches 1.. unless score $ql dke.f1 matches 21 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu22 dke.f1 matches 1.. unless score $ql dke.f1 matches 22 run scoreboard players add $qn dke.f1 1
execute unless score $qu23 dke.f1 matches 1.. unless score $ql dke.f1 matches 23 run scoreboard players add $qn dke.f1 1
execute unless score $qu24 dke.f1 matches 1.. unless score $ql dke.f1 matches 24 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu25 dke.f1 matches 1.. unless score $ql dke.f1 matches 25 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu26 dke.f1 matches 1.. unless score $ql dke.f1 matches 26 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu27 dke.f1 matches 1.. unless score $ql dke.f1 matches 27 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu28 dke.f1 matches 1.. unless score $ql dke.f1 matches 28 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu29 dke.f1 matches 1.. unless score $ql dke.f1 matches 29 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu30 dke.f1 matches 1.. unless score $ql dke.f1 matches 30 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
execute unless score $qu31 dke.f1 matches 1.. unless score $ql dke.f1 matches 31 unless score $p1s dke.compat matches 1..3 run scoreboard players add $qn dke.f1 1
