# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# ejecutor: jugador tocado por un beacon negro. Explosion de creeper (radio 2) con etiqueta PROPIA dke.ev.cre: f1/off (corre cada tick fuera de la fase 1) mata todo creeper dke.f1cre antes de que explote, por eso no se usa f1/hz_hit. Cooldown 20 ticks (dke.hzx).
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
# Ultimate v116: estallido morado. Forzar: /function dke:force/evolved_vortex
function dke:ev/hit_fx with storage dke:ev fx
summon minecraft:creeper ~ ~ ~ {Fuse:0,ignited:1b,ExplosionRadius:2b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:0b,Tags:["dke.ev.cre"]}
