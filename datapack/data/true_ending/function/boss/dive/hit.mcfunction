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
# v138: sin onda vertical durante DRAGON SMITE (el ataque lanza su propia onda horizontal). v62: en la fase 2 (dke.phase=3) la onda expansiva es VERTICAL (dke:p2/vwave_start); en el resto sigue siendo la horizontal de TRU.E
execute align y positioned ~ ~.2 ~ if entity @e[type=ender_dragon,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run function dke:p2/vwave_start
execute align y positioned ~ ~.2 ~ unless entity @e[type=ender_dragon,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run function true_ending:boss/shockwave/summon2
# v209: en Ender Dragon Prime TODOS los dives (simple, triple, super) lanzan tambien la onda HORIZONTAL, salvo el dive de ENDER GRID/DRAGON SMITE (que lleva su propia onda y no la vertical)
execute align y positioned ~ ~.2 ~ if entity @e[type=ender_dragon,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run function true_ending:boss/shockwave/summon2

# v189: SUPER DIVE
execute if entity @s[tag=dke.sdv] run function dke:sdv/hit
