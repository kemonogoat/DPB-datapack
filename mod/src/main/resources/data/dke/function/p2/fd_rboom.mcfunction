# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# ejecutor: brazo en el centro, el beacon ha vuelto: explosion de creeper cargado (como la explosion central del dive), y desaparecen beacon y brazo
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..16,limit=1] at @s run function dke:p2/fd_guard
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 3 force @a[distance=..128]
particle minecraft:electric_spark ~ ~1 ~ 4 2 4 0.5 80 force @a[distance=..128]
summon minecraft:creeper ~ ~ ~ {Fuse:0,ExplosionRadius:10b,ignited:1b,powered:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.fdcre2"]}
function dke:p2/fd_armdie
# Ultimate v122: explosion con onda. Forzar: /function dke:force/furious_dive
function dke:p2/fd_boom_fx
