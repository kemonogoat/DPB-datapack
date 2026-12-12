# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# v28: solo UNA explosion de creeper en el centro (sin explosion/explosion_emitter repartidas); se mantiene lo que se aleja.
# v343: explosion extra de la 3a FURIOUS FISSION (ejecutor: dragon). Usa las particulas VANILLA de la explosion de creeper (explosion_emitter / explosion): solo textura, sin dano ni bloques, para que Enhanced Explosions las pueda sustituir
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.4
playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
dpbvfx puff flash ~ ~ ~ 12 12 12 0 60 1 FFFFFF
dpbvfx puff boom ~ ~ ~ 0 0 0 0 1 2.5 FFB070
dpbvfx shape spark 1 0 FFFFFF 0,0,0,0,0,0,3,800 0,0,0,0,0,0,1.6,125 0,0,0,0,0,0,1.8,100 0,0,0,0,0,0,1.2,75 0,0,0,0.8,30,0.8,0.15,500
dpbvfx shape portal 1.2 0 E060FF 0,0,0,0,0,0,0.7,500 0,0,0,0,0,0,1.6,175 0,0,0,0,0,0,1.8,140 0,0,0,0,0,0,1.2,105
dpbvfx shape glow 0.8 0 B050C0 0,0,0,0,0,0,1.6,125 0,0,0,0,0,0,1.8,100 0,0,0,0,0,0,1.2,75
dpbvfx shape smoke 0.8 0 101010 0,0,0,0,0,0,1.6,75 0,0,0,0,0,0,1.8,60 0,0,0,0,0,0,1.2,45
dpbvfx shape glow 4 0 [1.0,1.0,1.0] 0,0,0,5,5,5,0,120
dpbvfx puff sonic ~ ~ ~ 0 0 0 0 1 1 2EE6FF
dpbvfx puff sonic ~ ~8 ~ 0 0 0 0 1 1 2EE6FF
dpbvfx puff sonic ~ ~-8 ~ 0 0 0 0 1 1 2EE6FF
dpbvfx puff flash ~0 ~ ~-36.95 3 10 3 0 10 1 FFFFFF
dpbvfx puff flash ~32 ~ ~-18.48 3 10 3 0 10 1 FFFFFF
dpbvfx puff flash ~32 ~ ~18.48 3 10 3 0 10 1 FFFFFF
dpbvfx puff flash ~0 ~ ~36.95 3 10 3 0 10 1 FFFFFF
dpbvfx puff flash ~-32 ~ ~18.48 3 10 3 0 10 1 FFFFFF
dpbvfx puff flash ~-32 ~ ~-18.48 3 10 3 0 10 1 FFFFFF
function dke:fi/sn_start
# Ultimate v121: destello final. Forzar: /function dke:force/ender_fission (o furious_fission)
function dke:fi/boom_fx
function dke:vfx/ar_16 {c:"[1.0,1.0,1.0]",s:2.5}
