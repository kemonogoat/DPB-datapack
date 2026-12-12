# DPB mod 1.0.41: ataques 33-39 de la Chaos Prison (Java PrisonAttacks: spell, sweep, fireballs, thunder, missiles, amethysts, lasers) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a33..a39
# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Ejecutor: dragon. Forzar: /function dke:force/cp/all_a
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: /function dke:force/cp/all_a
# Ultimate v88 PRUEBA: siguiente ataque de la lista de prueba ($cqa = posicion en la lista)
scoreboard players set $i dke.f1 0
execute if score $cqa dke.f1 matches 1 run scoreboard players set $i dke.f1 1
execute if score $cqa dke.f1 matches 2 run scoreboard players set $i dke.f1 2
execute if score $cqa dke.f1 matches 3 run scoreboard players set $i dke.f1 3
execute if score $cqa dke.f1 matches 4 run scoreboard players set $i dke.f1 4
execute if score $cqa dke.f1 matches 5 run scoreboard players set $i dke.f1 5
execute if score $cqa dke.f1 matches 6 run scoreboard players set $i dke.f1 6
execute if score $cqa dke.f1 matches 7 run scoreboard players set $i dke.f1 7
execute if score $cqa dke.f1 matches 8 run scoreboard players set $i dke.f1 8
execute if score $cqa dke.f1 matches 9 run scoreboard players set $i dke.f1 10
execute if score $cqa dke.f1 matches 10 run scoreboard players set $i dke.f1 11
execute if score $cqa dke.f1 matches 11 run scoreboard players set $i dke.f1 12
execute if score $cqa dke.f1 matches 12 run scoreboard players set $i dke.f1 13
execute if score $cqa dke.f1 matches 13 run scoreboard players set $i dke.f1 14
execute if score $cqa dke.f1 matches 14 run scoreboard players set $i dke.f1 15
execute if score $cqa dke.f1 matches 15 run scoreboard players set $i dke.f1 16
execute if score $cqa dke.f1 matches 16 run scoreboard players set $i dke.f1 17
execute if score $cqa dke.f1 matches 17 run scoreboard players set $i dke.f1 19
execute if score $cqa dke.f1 matches 18 run scoreboard players set $i dke.f1 19
execute if score $cqa dke.f1 matches 19 run scoreboard players set $i dke.f1 20
execute if score $cqa dke.f1 matches 20 run scoreboard players set $i dke.f1 21
execute if score $cqa dke.f1 matches 21 run scoreboard players set $i dke.f1 22
execute if score $cqa dke.f1 matches 22 run scoreboard players set $i dke.f1 23
execute if score $cqa dke.f1 matches 23 run scoreboard players set $i dke.f1 25
execute if score $cqa dke.f1 matches 24 run scoreboard players set $i dke.f1 26
execute if score $cqa dke.f1 matches 25 run scoreboard players set $i dke.f1 27
execute if score $cqa dke.f1 matches 26 run scoreboard players set $i dke.f1 28
execute if score $cqa dke.f1 matches 27 run scoreboard players set $i dke.f1 29
execute if score $cqa dke.f1 matches 28 run scoreboard players set $i dke.f1 30
execute if score $cqa dke.f1 matches 29 run scoreboard players set $i dke.f1 31
execute if score $cqa dke.f1 matches 30 run scoreboard players set $i dke.f1 32
execute if score $cqa dke.f1 matches 31 run scoreboard players set $i dke.f1 33
execute if score $cqa dke.f1 matches 32 run scoreboard players set $i dke.f1 34
execute if score $cqa dke.f1 matches 33 run scoreboard players set $i dke.f1 35
execute if score $cqa dke.f1 matches 34 run scoreboard players set $i dke.f1 36
execute if score $cqa dke.f1 matches 35 run scoreboard players set $i dke.f1 37
execute if score $cqa dke.f1 matches 36 run scoreboard players set $i dke.f1 38
execute if score $cqa dke.f1 matches 37 run scoreboard players set $i dke.f1 39
scoreboard players add $cqa dke.f1 1
execute if score $cqa dke.f1 matches 38.. run scoreboard players set $cqa dke.f1 0
