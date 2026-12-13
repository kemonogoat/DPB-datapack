# Ultimate v96: suelta la flecha en el punto desplazado ($(dx), $(dz)). Ejecutor: marker del punto. Forzar: /function dke:force/cp/t29
# DPB mod 1.0.35: flecha del mod que cae recta y atraviesa bloques, sin contorno (dpb.island.TowerFx; velocidad 3, dano 4,5) / ejecutor: marker del punto / forzar: /dpb attack cp/t29
$execute positioned ~$(dx) ~18 ~$(dz) rotated 0 90 run dpbhook tower shot 3 4.5 0.05
