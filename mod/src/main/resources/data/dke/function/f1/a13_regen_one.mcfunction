# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Como regen_one pero sin la guarda de $big; la torre queda marcada dke.f1hc
summon minecraft:end_crystal ~ ~ ~ {ShowBottom:1b,Tags:[dke.end_crystal,dke.entity,dke.ticking,smithed.entity,smithed.strict,dke.f1hc]}
execute as @e[type=minecraft:end_crystal,tag=dke.end_crystal,sort=nearest,limit=1,distance=..2] run function dke:crystals/regenerate/set_type
execute as @a[predicate=dke:dragon_lair] at @s run function dke:crystals/regenerate/end_crystal_effects
dpbvfx puff boom ~ ~1.5 ~ 3 3 3 0 10 1 FFD0A0
