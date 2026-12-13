# DPB mod 1.0.39: sin tipos de cristal del DKE (set_type borrado) / ejecutor: el de siempre / forzar: regeneracion de torres
# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
execute if score $big dke.f1 matches 1 run return 0
summon minecraft:end_crystal ~ ~ ~ {ShowBottom:1b,Tags:[dke.end_crystal,dke.entity,dke.ticking,smithed.entity,smithed.strict]}
execute as @a[predicate=dke:dragon_lair] at @s run function dke:crystals/regenerate/end_crystal_effects
# DPB mod 1.0.43: rehace las jaulas de barrotes al regenerar / ejecutor: marcador dke.f1next / forzar: /dpbhook island cages
dpbhook island cages
dpbvfx puff boom ~ ~1.5 ~ 3 3 3 0 10 1 FFD0A0
