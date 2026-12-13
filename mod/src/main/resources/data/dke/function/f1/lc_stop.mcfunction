# DPB mod 1.0.17: LASER DE BARRIDO con el mod (magenta, como el DEATHSTRIKE, con impacto pixelado en el suelo): el haz toca un bloque: final marcado como "sobre la isla" (dke.f1lh) e impacto / ejecutor: f1/lc_ray / forzar: /function dke:force/cp/t31
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1le","dke.f1lh"]}
execute positioned ~ ~1 ~ align y run function dke:f1/lc_hit
