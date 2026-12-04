# Ultimate v100: anade dke:lzr/impact en la zona. Ejecutor: dragon (punta del rayo). Forzar: /function dke:force/blast
# Ejecutor: dragon, en la punta del rayo. Explosion de creeper CARGADO en el suelo marcado.
# Etiqueta propia dke.lzr.cre: f1/off (que corre CADA TICK fuera de la fase 1) mata a todo creeper con dke.f1cre y por eso el creeper anterior moria antes de explotar.
# v72: rondas 1 y 2 = creeper SIN cargar (powered:0b); ronda 3 = cargado
execute if score $rep dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run summon minecraft:creeper ~ ~0.1 ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],Tags:["dke.lzr.cre"]}
execute unless score $rep dke.lzr matches 3 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run summon minecraft:creeper ~ ~0.1 ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:0b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],Tags:["dke.lzr.cre"]}
execute as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run particle end_rod ~ ~1 ~ 0 0 0 .2 2 force @a[distance=..256]
execute as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run particle end_rod ~ ~1 ~ 0 0 0 .4 2 force @a[distance=..256]
execute as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run function dke:lzr/impact
# Ultimate v129: FURIOUS BLAST: suelo de obsidiana y minas en cada impacto. Forzar: /function dke:force/furious_blast
execute if score $fur dke.lzr matches 1 as @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] at @s run function dke:fbl/impact
