# t=41: sale el laser. Sonido, rafaga de particulas witch dispersadas en medio de la figura y primer flash. Ejecutor: marcador de la figura.
execute unless score $act dke.ds matches 1 run function dke:sfx/sb4
execute if score $act dke.ds matches 1 run function dke:sfx/sb5
# v87: onda expansiva vertical completa (la del dive-V) centrada en la figura al salir el laser
# DPB mod 1.0.16: ondas del mod (anillos paralelos al plano del ojo, con su inclinacion; dano 16, dpb.ai.dragon.PlaneWave) en vez de marcadores con particulas / ejecutor: marcador dke.vrt.fig / forzar: /function dke:force/virtue_h
dpbvfx planewave ~ ~ ~ ^ ^ ^1 ff4fd8 16
# DPB mod 1.0.3: runas al impacto: circulo magico del mod en el suelo bajo la figura / forzar: /function dke:force/virtue_h
execute positioned over motion_blocking run dpbvfx sigil ~ ~0.05 ~ ff4fd8 6 70
