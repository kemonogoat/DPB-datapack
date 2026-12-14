# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v96: jugador tocado por el beacon lanzado de VIRTUE-V (ejecutor: el jugador, en su posicion). Explosion de creeper CARGADO con etiqueta propia dke.vrt.cre.
# CAUSA del fallo anterior: f1/bm_hit_p invocaba el creeper con la etiqueta dke.f1cre y f1/off (que corre CADA TICK fuera de la fase 1) mata todo creeper dke.f1cre antes de que explote.
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
tag @s add dke.f1bhit
summon minecraft:creeper ~ ~ ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.vrt.cre"]}
