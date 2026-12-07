# Ejecutor: jugador que toco el laser, en su posicion. Explosion de creeper cargado (mismo creeper que BLAST ronda 3).
scoreboard players set @s dke.vrt 20
summon minecraft:creeper ~ ~ ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],Tags:["dke.vrt.cre"]}
# DPB mod 1.0.3: runa pequena donde golpea / ejecutor: jugador golpeado
execute positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ ff4fd8 2.5 30
