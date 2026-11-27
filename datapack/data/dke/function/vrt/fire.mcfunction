# t=41: sale el laser. Sonido, rafaga de particulas witch dispersadas en medio de la figura y primer flash. Ejecutor: marcador de la figura.
execute unless score $act dke.ds matches 1 run function dke:sfx/sb4
execute if score $act dke.ds matches 1 run function dke:sfx/sb5
# v87: onda expansiva vertical completa (la del dive-V) centrada en la figura al salir el laser
execute positioned ~ ~0.2 ~ run function dke:vrt/wave_at
