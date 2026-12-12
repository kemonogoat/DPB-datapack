# Ultimate v108: en DIVE COMBO ($dvc dke.sq = 1) cada impacto anade dke:dvx/impact. Ejecutor: dragon/senuelo en el impacto. Forzar: /function dke:force/dive_combo
execute if score $dvc dke.sq matches 1 run function dke:dvx/impact
# Ultimate v113: impacto de GRAVITY-SHOCK (dragon con dke.gs.d). Forzar: /function dke:force/gravity_shock
execute if entity @s[tag=dke.gs.d] run function dke:gsh/fx_impact
execute if predicate dke:chance/50 run particle explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
particle explosion ~ ~ ~ 6 3 6 0 7 force @a[distance=..128]
playsound entity.generic.explode hostile @a[distance=..128] ~ ~ ~ 4.2 .8
function dke:sfx/sb9

execute as @e[distance=0.001..6,type=!#true_ending:misc] run damage @s 20 true_ending:mob_attack_pierce_shield_cooldown by @e[sort=nearest,limit=1,type=ender_dragon]
execute as @e[distance=6..12,type=!#true_ending:misc] run damage @s 16 true_ending:mob_attack_pierce_shield_cooldown by @e[sort=nearest,limit=1,type=ender_dragon]
execute if score pearlbreaking trueEnding_settings matches 1 positioned ~ ~ ~ as @e[distance=..7,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl



particle dragon_breath ~ ~.5 ~ 6 .2 6 .2 60 force @a[distance=..64]
# DPB mod 1.0.4: la onda de todos los dives es la del mod: recorre toda la isla y lleva el dano (16, una vez por jugador; se esquiva saltando: dpb.ai.dragon.DiveWave); sin las ondas de particulas vertical y horizontal / ejecutor: dragon en el impacto / forzar: /function dke:force/dive_combo
execute positioned over motion_blocking unless block ~ ~-1 ~ #minecraft:air run dpbvfx divewave ~ ~ ~ d45cff 16 30 16

# v189: SUPER DIVE
execute if entity @s[tag=dke.sdv] run function dke:sdv/hit
