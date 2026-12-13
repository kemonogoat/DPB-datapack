# DPB mod 1.0.51: a9 (sonic boom x3) vuelve a la bolsa: llevaba fuera desde v87 y nunca salia / ejecutor: dragon / forzar: /dpb attack cp/a9
# DPB mod 1.0.41: ataques 33-39 de la Chaos Prison (Java PrisonAttacks: spell, sweep, fireballs, thunder, missiles, amethysts, lasers) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a33..a39
# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Ejecutor: dragon. Forzar: automatico
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: automatico en Chaos Prison
# Ultimate v87-v88: cuenta en $pn los ataques de DRAGON (a1..a19, sin el 9) que aun no salieron en la vuelta, no son el ultimo y son validos ahora
scoreboard players set $pn dke.f1 0
execute unless score $pu1 dke.f1 matches 1.. unless score $pl dke.f1 matches 1 run scoreboard players add $pn dke.f1 1
execute unless score $pu2 dke.f1 matches 1.. unless score $pl dke.f1 matches 2 run scoreboard players add $pn dke.f1 1
execute unless score $pu3 dke.f1 matches 1.. unless score $pl dke.f1 matches 3 run scoreboard players add $pn dke.f1 1
execute unless score $pu4 dke.f1 matches 1.. unless score $pl dke.f1 matches 4 run scoreboard players add $pn dke.f1 1
execute unless score $pu5 dke.f1 matches 1.. unless score $pl dke.f1 matches 5 run scoreboard players add $pn dke.f1 1
execute unless score $pu6 dke.f1 matches 1.. unless score $pl dke.f1 matches 6 run scoreboard players add $pn dke.f1 1
execute unless score $pu7 dke.f1 matches 1.. unless score $pl dke.f1 matches 7 run scoreboard players add $pn dke.f1 1
execute unless score $pu8 dke.f1 matches 1.. unless score $pl dke.f1 matches 8 run scoreboard players add $pn dke.f1 1
execute unless score $pu9 dke.f1 matches 1.. unless score $pl dke.f1 matches 9 run scoreboard players add $pn dke.f1 1
execute unless score $pu10 dke.f1 matches 1.. unless score $pl dke.f1 matches 10 run scoreboard players add $pn dke.f1 1
execute unless score $pu11 dke.f1 matches 1.. unless score $pl dke.f1 matches 11 unless score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players add $pn dke.f1 1
execute unless score $pu12 dke.f1 matches 1.. unless score $pl dke.f1 matches 12 run scoreboard players add $pn dke.f1 1
execute unless score $pu13 dke.f1 matches 1.. unless score $pl dke.f1 matches 13 unless score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players add $pn dke.f1 1
execute unless score $pu14 dke.f1 matches 1.. unless score $pl dke.f1 matches 14 run scoreboard players add $pn dke.f1 1
execute unless score $pu15 dke.f1 matches 1.. unless score $pl dke.f1 matches 15 run scoreboard players add $pn dke.f1 1
execute unless score $pu16 dke.f1 matches 1.. unless score $pl dke.f1 matches 16 run scoreboard players add $pn dke.f1 1
execute unless score $pu17 dke.f1 matches 1.. unless score $pl dke.f1 matches 17 run scoreboard players add $pn dke.f1 1
execute unless score $pu19 dke.f1 matches 1.. unless score $pl dke.f1 matches 19 run scoreboard players add $pn dke.f1 1
execute unless score $pu20 dke.f1 matches 1.. unless score $pl dke.f1 matches 20 run scoreboard players add $pn dke.f1 1
execute unless score $pu21 dke.f1 matches 1.. unless score $pl dke.f1 matches 21 run scoreboard players add $pn dke.f1 1
execute unless score $pu22 dke.f1 matches 1.. unless score $pl dke.f1 matches 22 run scoreboard players add $pn dke.f1 1
execute unless score $pu23 dke.f1 matches 1.. unless score $pl dke.f1 matches 23 run scoreboard players add $pn dke.f1 1
execute unless score $pu25 dke.f1 matches 1.. unless score $pl dke.f1 matches 25 run scoreboard players add $pn dke.f1 1
execute unless score $pu26 dke.f1 matches 1.. unless score $pl dke.f1 matches 26 run scoreboard players add $pn dke.f1 1
execute unless score $pu27 dke.f1 matches 1.. unless score $pl dke.f1 matches 27 run scoreboard players add $pn dke.f1 1
execute unless score $pu28 dke.f1 matches 1.. unless score $pl dke.f1 matches 28 run scoreboard players add $pn dke.f1 1
execute unless score $pu29 dke.f1 matches 1.. unless score $pl dke.f1 matches 29 run scoreboard players add $pn dke.f1 1
execute unless score $pu30 dke.f1 matches 1.. unless score $pl dke.f1 matches 30 run scoreboard players add $pn dke.f1 1
execute unless score $pu31 dke.f1 matches 1.. unless score $pl dke.f1 matches 31 run scoreboard players add $pn dke.f1 1
execute unless score $pu32 dke.f1 matches 1.. unless score $pl dke.f1 matches 32 run scoreboard players add $pn dke.f1 1
execute unless score $pu33 dke.f1 matches 1.. unless score $pl dke.f1 matches 33 run scoreboard players add $pn dke.f1 1
execute unless score $pu34 dke.f1 matches 1.. unless score $pl dke.f1 matches 34 run scoreboard players add $pn dke.f1 1
execute unless score $pu35 dke.f1 matches 1.. unless score $pl dke.f1 matches 35 run scoreboard players add $pn dke.f1 1
execute unless score $pu36 dke.f1 matches 1.. unless score $pl dke.f1 matches 36 run scoreboard players add $pn dke.f1 1
execute unless score $pu37 dke.f1 matches 1.. unless score $pl dke.f1 matches 37 run scoreboard players add $pn dke.f1 1
execute unless score $pu38 dke.f1 matches 1.. unless score $pl dke.f1 matches 38 run scoreboard players add $pn dke.f1 1
execute unless score $pu39 dke.f1 matches 1.. unless score $pl dke.f1 matches 39 run scoreboard players add $pn dke.f1 1
