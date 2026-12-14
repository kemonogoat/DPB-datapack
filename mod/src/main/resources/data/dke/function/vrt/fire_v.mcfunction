# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.44: ondas de VIRTUE (planewave y sigil) del mismo color que la figura (c68cff) / ejecutor: el de VIRTUE / forzar: /dpb attack virtue_v
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# VIRTUE-V t=41 (v129): aparece el beacon (haz vertical estatico) a NIVEL DEL SUELO bajo la figura (v94) y cae un rayo sobre el. Ejecutor: marcador de la figura (10 bloques sobre el jugador).
# sonido del Wither al aparecer: lo oyen todos los jugadores del lair desde cualquier distancia (volumen minimo 1)
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 700 1 1
execute positioned over motion_blocking run function dke:vrt/fire_v_bc
# v96: onda expansiva TE HORIZONTAL (sin seguir el suelo), a la misma altura de la figura (10 bloques sobre el jugador). Sustituye a la vertical de v94.
function dke:p2/hwave
# DPB mod 1.0.3: runas al impacto en el suelo bajo la figura / forzar: /function dke:force/virtue_v
execute positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ c68cff 7 70
