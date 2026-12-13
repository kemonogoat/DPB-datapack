# DPB mod 1.0.51: marcado del sonic boom con VFX (lines aim) en vez de particulas sculk_soul / ejecutor: dragon (as marcador dke.f1drm) / forzar: /dpb attack cp/a10
scoreboard players operation $m2 dke.f1 = $t dke.f1
scoreboard players operation $m2 dke.f1 %= $4 dke.f1
execute if score $m2 dke.f1 matches 0 as @e[type=minecraft:marker,tag=dke.f1drm] positioned ~ ~2 ~ run dpbvfx lines aim ~ ~ ~ 1 0 1fc8c0 5
