# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.44: ondas de VIRTUE (planewave y sigil) del mismo color que la figura (c68cff) / ejecutor: el de VIRTUE / forzar: /dpb attack virtue_v
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# t=41: sale el laser. Sonido, rafaga de particulas witch dispersadas en medio de la figura y primer flash. Ejecutor: marcador de la figura.
execute unless score $act dke.ds matches 1 run function dke:sfx/sb4
execute if score $act dke.ds matches 1 run function dke:sfx/sb5
# v87: onda expansiva vertical completa (la del dive-V) centrada en la figura al salir el laser
# DPB mod 1.0.16: ondas del mod (anillos paralelos al plano del ojo, con su inclinacion; dano 16, dpb.ai.dragon.PlaneWave) en vez de marcadores con particulas / ejecutor: marcador dke.vrt.fig / forzar: /function dke:force/virtue_h
dpbvfx planewave ~ ~ ~ ^ ^ ^1 c68cff 16
# DPB mod 1.0.3: runas al impacto: circulo magico del mod en el suelo bajo la figura / forzar: /function dke:force/virtue_h
execute positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ c68cff 6 70
