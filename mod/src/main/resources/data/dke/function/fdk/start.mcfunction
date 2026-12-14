# DPB mod 1.0.69: ATAQUE FURIOUS DISK | Prime (fase 3), FURIOUS | id 34
# DPB mod 1.0.69: ATAQUE que hace: 3 discos que bajan al suelo, van a las puntas de un triangulo y estallan en bloques de magma / ejecutor: dragon / forzar: /dpb attack furious_disk
# Ultimate v207: inicio de FURIOUS DISK: 3 discos (centros dke.fdk.c1..c3 a 5 bloques del dragon, a 0/120/240 grados) que bajan al suelo (dke.fdk.ds1..3) y van cada uno a una punta del triangulo; el dragon queda ocupado 30 ticks ($fka) / ejecutor: dragon (p2/sq_pick id 34) / forzar: /function dke:force/furious_disk
function dke:fdk/clean
scoreboard players set $fka dke.fdk 30
scoreboard players set $ph dke.fdk 1
scoreboard players set $t dke.fdk 0
scoreboard players set $n dke.fdk 0
scoreboard players set $ln dke.fdk 0
execute rotated 0 0 run summon minecraft:marker ^ ^ ^5 {Tags:["dke.fdk.c","dke.fdk.c1"]}
execute rotated 120 0 run summon minecraft:marker ^ ^ ^5 {Tags:["dke.fdk.c","dke.fdk.c2"]}
execute rotated 240 0 run summon minecraft:marker ^ ^ ^5 {Tags:["dke.fdk.c","dke.fdk.c3"]}
function dke:fdk/st_one {i:1,r:0}
function dke:fdk/st_one {i:2,r:120}
function dke:fdk/st_one {i:3,r:240}
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..96] ~ ~ ~ 3 0.4
playsound minecraft:entity.blaze.shoot hostile @a[distance=..96] ~ ~ ~ 3 0.5
