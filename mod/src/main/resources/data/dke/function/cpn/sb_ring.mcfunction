# Ultimate v198: a20: anillo de 6 balas (cada 60 grados, a 9 bloques para no tocar al dragon) / ejecutor: dragon / forzar: /function dke:force/cp/a20
playsound minecraft:entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.8
execute rotated 0 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
execute rotated 60 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
execute rotated 120 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
execute rotated 180 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
execute rotated 240 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
execute rotated 300 0 positioned ^ ^-1 ^9 run function dke:cpn/sb_one
