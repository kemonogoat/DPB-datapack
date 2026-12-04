# Ultimate v198: a24: el creeper tira una TNT encendida en arco al jugador mas cercano (reusa f1/x5t_fire) / ejecutor: creeper dke.cpncr / forzar: /function dke:force/cp/a24
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1xt
playsound minecraft:entity.creeper.primed hostile @a[distance=..48] ~ ~ ~ 1.5 1.3
function dke:f1/x5t_fire
tag @a remove dke.f1xt
