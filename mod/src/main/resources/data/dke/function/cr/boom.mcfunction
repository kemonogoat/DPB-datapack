# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: explosion del mod; ejecutor: blaze/breeze / forzar: Crystal Raid o Chimera
# v281: explosion de CREEPER CARGADO al acabar los 3 s de invulnerabilidad del spawn (solo ese inicio; no tras las recargas). Ejecutor: blaze/breeze, en su posicion.
# Es una simulacion sin bloques rotos ni dano al blaze (se ejecuta con el blaze aun invulnerable, y ademas su vida se restaura en sh_tick). Dano de creeper cargado (poder 6, radio de dano 12) por franjas de distancia, como explosion normal (armadura y proteccion contra explosiones aplican)
function dke:dv/c {c:"burst ~ ~0.9 ~ ffb060 4.5"}
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 4 0.9
execute positioned ~ ~0.9 ~ as @a[distance=..3,gamemode=!spectator] run damage @s 56 minecraft:explosion
execute positioned ~ ~0.9 ~ as @a[distance=3.001..6,gamemode=!spectator] run damage @s 32 minecraft:explosion
execute positioned ~ ~0.9 ~ as @a[distance=6.001..9,gamemode=!spectator] run damage @s 14 minecraft:explosion
execute positioned ~ ~0.9 ~ as @a[distance=9.001..12,gamemode=!spectator] run damage @s 5 minecraft:explosion
