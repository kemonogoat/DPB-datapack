# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# v28: solo UNA explosion de creeper en el centro (sin explosion/explosion_emitter repartidas); se mantiene lo que se aleja.
# v343: explosion extra de la 3a FURIOUS FISSION (ejecutor: dragon). Usa las particulas VANILLA de la explosion de creeper (explosion_emitter / explosion): solo textura, sin dano ni bloques, para que Enhanced Explosions las pueda sustituir
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.4
playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
function dke:fi/sn_start
# Ultimate v121: destello final. Forzar: /function dke:force/ender_fission (o furious_fission)
function dke:fi/boom_fx
# DPB mod 1.0.28: explosion grande de lineas del mod (rayos, ondas y aro a doble tamano, blanca y violeta) en lugar de puff, shapes, ondas sonicas y el anillo de puntos ar_16. Ejecutor: dragon. Forzar: /dpb attack furious_fission
dpbvfx lines blast ~ ~ ~ 2.5 0 59EEFF 30
dpbvfx lines blast ~ ~ ~ 1.8 0 FF7A1A 34
execute positioned over motion_blocking run dpbvfx lines wave ~ ~0.2 ~ 40 0 FF8C1A 24
