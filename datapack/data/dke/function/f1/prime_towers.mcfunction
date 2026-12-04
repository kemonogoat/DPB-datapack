# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v315: ENDER DRAGON PRIME (dke.phase=3): las torres (cristales) usan el MISMO sistema de ataques de torre que Chaos Prison (f1/towers: t1..t30, bolsa aleatoria, 1 torre a la vez).
# Se llama cada tick desde p2/sched (solo con dragon en fase 3). No toca $dke.f1 (asi no cambian rayos/minas ni el resto de la logica de Prime).
function dke:fx/cp/trail
scoreboard players set $pt dke.f1 0
# v322: NO durante la secuencia del huevo / dialogos de interludio ($seq=1, dragon con dke.seq=1) ni durante la fase "¿?" ($p1s=1): ahi los cristales se regeneran pero las torres no deben atacar
execute if score $seq dke.compat matches 1 run return run function dke:f1/prime_off_chk
execute if score $p1s dke.compat matches 1 run return run function dke:f1/prime_off_chk
execute if entity @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,scores={dke.seq=1},limit=1] run return run function dke:f1/prime_off_chk
execute if entity @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,limit=1] run scoreboard players set $pt dke.f1 1
execute unless score $pt dke.f1 matches 1 if score $ptw dke.f1 matches 1 run function dke:f1/prime_off
execute unless score $pt dke.f1 matches 1 run return 0
execute unless score $ptw dke.f1 matches 1 run scoreboard players set $tcv dke.f1 20
execute unless score $ptw dke.f1 matches 1 run function dke:f1/init
scoreboard players reset $init dke.f1
scoreboard players set $ptw dke.f1 1
execute unless entity @a[gamemode=!spectator,predicate=dke:dragon_lair,limit=1] run return 0
function dke:f1/towers
