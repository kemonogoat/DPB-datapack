# DPB mod 1.0.17: laser de sculk hacia arriba con ondas del warden que suben pegadas a el (lo dibuja el mod; antes sonic_boom de particulas). Mismo dano que antes: 10 en un cilindro de 1,6 hasta 128 bloques / ejecutor y posicion: punto del suelo / forzar: /function dke:force/cp/t15 o t17
dpbvfx fx sculkbeam ~ ~ ~ ~ ~1 ~ 1fc8c0 1.6 26
function dke:sfx/sb2
playsound minecraft:block.sculk_catalyst.bloom hostile @a[distance=..48] ~ ~ ~ 2 0.6
tag @a[gamemode=!spectator,distance=..140] add dke.skc
scoreboard players set $r dke.f1 0
function dke:f1/sculk_ray
tag @a remove dke.skc
