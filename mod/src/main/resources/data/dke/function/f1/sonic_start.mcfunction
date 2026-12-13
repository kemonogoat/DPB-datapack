# DPB mod 1.0.51: sonic boom con la textura vanilla del warden (lines sboom, 64 bloques) / ejecutor: dragon o torre, mirando al blanco / forzar: /dpb attack cp/a9
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/sonic_hit
function dke:sfx/sb2
scoreboard players set $r dke.f1 0
dpbvfx lines sboom ~ ~ ~ 64 0 2EE6FF 16
function dke:f1/sonic_ray
