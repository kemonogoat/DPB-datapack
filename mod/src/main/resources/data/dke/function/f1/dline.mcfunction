# DPB mod 1.0.53: mira de fijado nueva (lines aim, a = ticks hasta quedar fija: 40 en a9, 60 en a10) / ejecutor: dragon (as marcador) / forzar: /dpb attack cp/a9 o cp/a10
# DPB mod 1.0.51: marcado del sonic boom con VFX (lines aim: del dragon al marcador) en vez de particulas sculk_soul / ejecutor: dragon (as marcador dke.f1dmark) / forzar: /dpb attack cp/a9
scoreboard players operation $m2 dke.f1 = $t dke.f1
scoreboard players operation $m2 dke.f1 %= $2 dke.f1
execute if score $m2 dke.f1 matches 0 as @e[type=minecraft:marker,tag=dke.f1dmark] positioned ~ ~2 ~ run dpbvfx lines aim ~ ~ ~ 40 0 1fc8c0 3
