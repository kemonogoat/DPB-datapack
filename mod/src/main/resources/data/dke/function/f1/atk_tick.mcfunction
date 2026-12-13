# DPB mod 1.0.41: ataques 33-39 de la Chaos Prison (Java PrisonAttacks: spell, sweep, fireballs, thunder, missiles, amethysts, lasers) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a33..a39
# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Ejecutor: dragon. Forzar: /function dke:force/cp/a<N>
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players add $t dke.f1 1
execute if score $t dke.f1 matches 1 at @s run function dke:fx/cp/a_start
execute if score $a dke.f1 matches 1 run function dke:f1/a1
execute if score $a dke.f1 matches 2 run function dke:f1/a2
execute if score $a dke.f1 matches 3 run function dke:f1/a3
execute if score $a dke.f1 matches 4 run function dke:f1/a4
execute if score $a dke.f1 matches 5 run function dke:f1/a5
execute if score $a dke.f1 matches 6 run function dke:f1/a6
execute if score $a dke.f1 matches 7 run function dke:f1/a7
execute if score $a dke.f1 matches 8 run function dke:f1/a8
execute if score $a dke.f1 matches 9 run function dke:f1/a9
execute if score $a dke.f1 matches 10 run function dke:f1/a10
execute if score $a dke.f1 matches 11 run function dke:f1/a11
execute if score $a dke.f1 matches 12 run function dke:f1/a12
execute if score $a dke.f1 matches 13 run function dke:f1/a13
execute if score $a dke.f1 matches 14 run function dke:f1/a14
execute if score $a dke.f1 matches 15 run function dke:f1/a15
execute if score $a dke.f1 matches 16 run function dke:f1/a16
execute if score $a dke.f1 matches 17 run function dke:f1/a17
execute if score $a dke.f1 matches 19 run function dke:f1/a19
execute if score $a dke.f1 matches 20 run function dke:cpn/a20
execute if score $a dke.f1 matches 21 run function dke:cpn/a21
execute if score $a dke.f1 matches 22 run function dke:cpn/a22
execute if score $a dke.f1 matches 23 run function dke:cpn/a23
execute if score $a dke.f1 matches 25 run function dke:cpn/a25
execute if score $a dke.f1 matches 26 run function dke:cpn/a26
execute if score $a dke.f1 matches 27 run function dke:cpn/a27
execute if score $a dke.f1 matches 28 run function dke:cpn/a28
execute if score $a dke.f1 matches 29 run function dke:cpn/a29
execute if score $a dke.f1 matches 30 run function dke:cpn/a30
execute if score $a dke.f1 matches 31 run function dke:cpn/a31
execute if score $a dke.f1 matches 32 run function dke:cpn/a32
execute if score $a dke.f1 matches 33 run function dke:cpn/a33
execute if score $a dke.f1 matches 34 run function dke:cpn/a34
execute if score $a dke.f1 matches 35 run function dke:cpn/a35
execute if score $a dke.f1 matches 36 run function dke:cpn/a36
execute if score $a dke.f1 matches 37 run function dke:cpn/a37
execute if score $a dke.f1 matches 38 run function dke:cpn/a38
execute if score $a dke.f1 matches 39 run function dke:cpn/a39
