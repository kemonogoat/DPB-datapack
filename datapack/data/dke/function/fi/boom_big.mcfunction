# v28: solo UNA explosion de creeper en el centro (sin explosion/explosion_emitter repartidas); se mantiene lo que se aleja.
# v343: explosion extra de la 3a FURIOUS FISSION (ejecutor: dragon). Usa las particulas VANILLA de la explosion de creeper (explosion_emitter / explosion): solo textura, sin dano ni bloques, para que Enhanced Explosions las pueda sustituir
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.4
playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
particle minecraft:flash ~ ~ ~ 12 12 12 0 60 force @a[distance=..170]
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..170]
particle minecraft:end_rod ~ ~ ~ 0 0 0 3 800 force @a[distance=..170]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 0.7 500 force @a[distance=..170]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 1.6 175 force @a[distance=..170]
particle minecraft:witch ~ ~ ~ 0 0 0 1.6 125 force @a[distance=..170]
particle minecraft:end_rod ~ ~ ~ 0 0 0 1.6 125 force @a[distance=..170]
particle minecraft:squid_ink ~ ~ ~ 0 0 0 1.6 75 force @a[distance=..170]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 1.8 140 force @a[distance=..170]
particle minecraft:witch ~ ~ ~ 0 0 0 1.8 100 force @a[distance=..170]
particle minecraft:end_rod ~ ~ ~ 0 0 0 1.8 100 force @a[distance=..170]
particle minecraft:squid_ink ~ ~ ~ 0 0 0 1.8 60 force @a[distance=..170]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 1.2 105 force @a[distance=..170]
particle minecraft:witch ~ ~ ~ 0 0 0 1.2 75 force @a[distance=..170]
particle minecraft:end_rod ~ ~ ~ 0 0 0 1.2 75 force @a[distance=..170]
particle minecraft:squid_ink ~ ~ ~ 0 0 0 1.2 45 force @a[distance=..170]
particle minecraft:end_rod ~ ~ ~ 0.8 30 0.8 0.15 500 force @a[distance=..170]
particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 5 5 5 0 120 force @a[distance=..170]
particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force @a[distance=..170]
particle minecraft:sonic_boom ~ ~8 ~ 0 0 0 0 1 force @a[distance=..170]
particle minecraft:sonic_boom ~ ~-8 ~ 0 0 0 0 1 force @a[distance=..170]
particle minecraft:flash ~0 ~ ~-36.95 3 10 3 0 10 force @a[distance=..170]
particle minecraft:flash ~32 ~ ~-18.48 3 10 3 0 10 force @a[distance=..170]
particle minecraft:flash ~32 ~ ~18.48 3 10 3 0 10 force @a[distance=..170]
particle minecraft:flash ~0 ~ ~36.95 3 10 3 0 10 force @a[distance=..170]
particle minecraft:flash ~-32 ~ ~18.48 3 10 3 0 10 force @a[distance=..170]
particle minecraft:flash ~-32 ~ ~-18.48 3 10 3 0 10 force @a[distance=..170]
function dke:fi/sn_start
# Ultimate v121: destello final. Forzar: /function dke:force/ender_fission (o furious_fission)
function dke:fi/boom_fx
function dke:vfx/ar_16 {c:"[1.0,1.0,1.0]",s:2.5}
