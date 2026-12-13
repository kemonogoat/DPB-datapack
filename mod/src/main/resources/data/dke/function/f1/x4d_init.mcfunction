# DPB mod 1.0.51: aviso de la cruz con VFX (lines cross, 40 ticks) en vez de particulas dust / ejecutor: dragon / forzar: /dpb attack cp/a17
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/fang
tag @a remove dke.f1xd
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1xd
kill @e[type=minecraft:marker,tag=dke.f1xcd]
execute at @a[tag=dke.f1xd,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1xcd","dke.f1xmd"]}
execute at @e[type=minecraft:marker,tag=dke.f1xcd,limit=1] run dpbvfx lines cross ~ ~ ~ 8 0 FF2E4D 42
playsound minecraft:entity.evoker.prepare_attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1
