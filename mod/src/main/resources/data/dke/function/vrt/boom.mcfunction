# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.44: ondas de VIRTUE (planewave y sigil) del mismo color que la figura (c68cff) / ejecutor: el de VIRTUE / forzar: /dpb attack virtue_v
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ejecutor: jugador que toco el laser, en su posicion. Explosion de creeper cargado (mismo creeper que BLAST ronda 3).
scoreboard players set @s dke.vrt 20
summon minecraft:creeper ~ ~ ~ {Fuse:0,ExplosionRadius:3b,ignited:1b,powered:1b,NoAI:1b,NoGravity:1b,Invulnerable:1b,PersistenceRequired:1b,Health:1000.0f,attributes:[{id:"minecraft:generic.max_health",base:1000.0d}],Tags:["dke.vrt.cre"]}
# DPB mod 1.0.3: runa pequena donde golpea / ejecutor: jugador golpeado
execute positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ c68cff 2.5 30
