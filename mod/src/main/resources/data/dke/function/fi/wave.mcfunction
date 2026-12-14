# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.28: onda expansiva de la 3a FURIOUS FISSION con lineas del mod (anillos horizontales, dos aros verticales y rayas por el suelo, 14 ticks) en lugar de shapes de puntos; se mantienen los sonidos. Ejecutor: dragon ($fw 1..14). Forzar: /dpb attack furious_fission
execute if score $fw dke.fi matches 1 run dpbvfx lines wave ~ ~ ~ 44 0 FF7A1A 16
execute if score $fw dke.fi matches 1 positioned over motion_blocking run dpbvfx lines wave ~ ~0.2 ~ 36 0 FF8C1A 14
execute if score $fw dke.fi matches 3 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
execute if score $fw dke.fi matches 3 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
execute if score $fw dke.fi matches 6 run playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
execute if score $fw dke.fi matches 6 run playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
execute if score $fw dke.fi matches 10 run playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
execute if score $fw dke.fi matches 10 run playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
