# DPB mod 1.0.41: ataques 33-39 de la Chaos Prison (Java PrisonAttacks: spell, sweep, fireballs, thunder, missiles, amethysts, lasers) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a33..a39
# DPB mod 1.0.40: ataques 26-32 de la Chaos Prison (Java PrisonAttacks: slam, meteors, rods, servants, bounce, sonic, igloo) en la bolsa / ejecutor: dragon / forzar: /dpb attack cp/a26..a32
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players set $init dke.f1 1
scoreboard players set $a dke.f1 0
scoreboard players set $i dke.f1 0
scoreboard players set $c dke.f1 40
scoreboard players set $ta dke.f1 0
scoreboard players set $ti dke.f1 0
scoreboard players operation $tc dke.f1 = $tcv dke.f1
scoreboard players set $n2 dke.f1 0
scoreboard players set $p2 dke.f1 0
scoreboard players set $p3 dke.f1 0
scoreboard players set $p5 dke.f1 0
kill @e[type=minecraft:marker,tag=dke.f1pos]
execute as @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1pos"]}
# DPB mod 1.0.43: jaulas de barrotes de las torres rehechas al empezar la Chaos Prison / ejecutor: dragon / forzar: /dpbhook island cages
dpbhook island cages
scoreboard players set $hzt dke.f1 0
scoreboard players set $big dke.f1 0
scoreboard players set $hr dke.f1 0
scoreboard players set $h dke.f1 0
# v61: bolsas de ataques
scoreboard players set $pl dke.f1 0
scoreboard players set $ql dke.f1 0
scoreboard players set $pu1 dke.f1 0
scoreboard players set $pu2 dke.f1 0
scoreboard players set $pu3 dke.f1 0
scoreboard players set $pu4 dke.f1 0
scoreboard players set $pu5 dke.f1 0
scoreboard players set $pu6 dke.f1 0
scoreboard players set $pu7 dke.f1 0
scoreboard players set $pu8 dke.f1 0
scoreboard players set $pu9 dke.f1 0
scoreboard players set $pu10 dke.f1 0
scoreboard players set $pu11 dke.f1 0
scoreboard players set $pu12 dke.f1 0
scoreboard players set $pu13 dke.f1 0
scoreboard players set $pu14 dke.f1 0
scoreboard players set $pu15 dke.f1 0
scoreboard players set $pu16 dke.f1 0
scoreboard players set $pu17 dke.f1 0
scoreboard players set $pu18 dke.f1 0
scoreboard players set $pu19 dke.f1 0
# Ultimate v199: tambien se reinician a20-a25 y la espera de a11/a13
scoreboard players set $pu20 dke.f1 0
scoreboard players set $pu21 dke.f1 0
scoreboard players set $pu22 dke.f1 0
scoreboard players set $pu23 dke.f1 0
scoreboard players set $pu24 dke.f1 0
scoreboard players set $pu25 dke.f1 0
scoreboard players set $pu26 dke.f1 0
scoreboard players set $pu27 dke.f1 0
scoreboard players set $pu28 dke.f1 0
scoreboard players set $pu29 dke.f1 0
scoreboard players set $pu30 dke.f1 0
scoreboard players set $pu31 dke.f1 0
scoreboard players set $pu32 dke.f1 0
scoreboard players set $pu33 dke.f1 0
scoreboard players set $pu34 dke.f1 0
scoreboard players set $pu35 dke.f1 0
scoreboard players set $pu36 dke.f1 0
scoreboard players set $pu37 dke.f1 0
scoreboard players set $pu38 dke.f1 0
scoreboard players set $pu39 dke.f1 0
scoreboard players set $wbig dke.f1 0
scoreboard players set $qu1 dke.f1 0
scoreboard players set $qu2 dke.f1 0
scoreboard players set $qu3 dke.f1 0
scoreboard players set $qu4 dke.f1 0
scoreboard players set $qu7 dke.f1 0
scoreboard players set $qu8 dke.f1 0
scoreboard players set $qu10 dke.f1 0
scoreboard players set $qu12 dke.f1 0
scoreboard players set $qu13 dke.f1 0
scoreboard players set $qu14 dke.f1 0
scoreboard players set $qu15 dke.f1 0
scoreboard players set $qu16 dke.f1 0
scoreboard players set $qu17 dke.f1 0
scoreboard players set $qu19 dke.f1 0
scoreboard players set $qu20 dke.f1 0
scoreboard players set $qu21 dke.f1 0
scoreboard players set $qu22 dke.f1 0
scoreboard players set $qu23 dke.f1 0
scoreboard players set $qu24 dke.f1 0
scoreboard players set $qu25 dke.f1 0
scoreboard players set $qu26 dke.f1 0
scoreboard players set $qu27 dke.f1 0
scoreboard players set $qu28 dke.f1 0
scoreboard players set $qu29 dke.f1 0
scoreboard players set $qu30 dke.f1 0
