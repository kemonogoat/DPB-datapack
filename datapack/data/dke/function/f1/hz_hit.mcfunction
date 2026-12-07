# Ejecutor: jugador alcanzado por un rayo. Explosion de creeper (radio 2, no rompe bloques: el mod protege la isla) con su sonido y animacion; cooldown 20 ticks por jugador
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
summon minecraft:creeper ~ ~ ~ {Fuse:0,ignited:1b,ExplosionRadius:2b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.f1cre"]}
