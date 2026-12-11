# DPB mod 1.0.17: dano del laser de sculk, bloque a bloque hacia arriba y sin particulas; cada jugador una sola vez / ejecutor: f1/sculk_up / forzar: /function dke:force/cp/t15
scoreboard players add $r dke.f1 1
execute as @a[tag=dke.skc,distance=..1.6] run function dke:f1/sculk_hit
execute unless score $r dke.f1 matches 128.. positioned ~ ~1 ~ run function dke:f1/sculk_ray
