# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v153: crea el hacha clavada antes de borrar la lanzada (para copiar su giro). Ejecutor: marcador C. Forzar: /function dke:force/ender_blade
# v115: impacto del hacha. Ejecutor: marcador, en C. Onda expansiva TE horizontal + explosion de creeper cargado + trueno del tridente.
summon minecraft:creeper ~ ~0.1 ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],Tags:["dke.ebl.cre"]}
playsound dke:ebl.axe_impact hostile @a[distance=..128] ~ ~ ~ 5.6 1
playsound dke:ebl.axe_impact hostile @a[distance=..128] ~ ~ ~ 5.6 1
execute positioned ~ ~0.2 ~ run function dke:p2/hwave_g
# v230: el hacha levantada desaparece y queda el hacha 3D clavada
function dke:ebl/axe_s
kill @e[type=minecraft:item_display,tag=dke.ebl.axa,distance=..14]
