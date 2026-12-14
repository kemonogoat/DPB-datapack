# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# explosion del dive central (ejecutor: el dive central, en el suelo). Se invoca un creeper mutante (mutantmonsters:mutant_creeper) y se da la explosion de creeper cargado (creeper vanilla powered con fuse 0 y radio grande, porque no se conoce el NBT de carga/explosion del mutante).
scoreboard players set $fdb dke.sq 1
scoreboard players set $fdl dke.sq 1
summon mutantmonsters:mutant_creeper ~ ~ ~ {NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.fdcre"]}
summon minecraft:creeper ~ ~ ~ {Fuse:0,ExplosionRadius:10b,ignited:1b,powered:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.fdcre2"]}
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 3 force @a[distance=..128]
particle minecraft:electric_spark ~ ~1 ~ 4 2 4 0.5 80 force @a[distance=..128]
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
# Ultimate v122: explosion con onda. Forzar: /function dke:force/furious_dive
function dke:p2/fd_boom_fx
kill @s
