# DPB mod 1.0.33: colores complementarios (morado -> 2E9BFF, blanco -> FFA62E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ejecutor: marcador de la onda vertical (en su posicion). Misma onda que la de TRU.E (boss/shockwave/root2): mismas particulas, 16 de dano en 1,4 bloques, 1 bloque/tick, 105 ticks; pero atraviesa las paredes (no sigue el relieve)
scoreboard players add @s dke.vw 1
execute if predicate true_ending:chance/33_percent if predicate dke:chance/50 run particle dust{color:[0.18,0.608,1.0],scale:1.2} ^ ^ ^ .5 .5 .5 0 1 force @a[distance=..48]
execute if predicate true_ending:chance/33_percent run particle electric_spark ^ ^ ^ .5 .5 .5 0 1 force @a[distance=..128]
execute as @e[distance=..1.4,type=!#true_ending:misc] run damage @s 16 true_ending:mob_attack_pierce_shield by @e[type=ender_dragon,limit=1,sort=nearest]
execute if score pearlbreaking trueEnding_settings matches 1 as @e[distance=..1.4,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl
execute if score @s dke.vw matches 1..105 run tp @s ^ ^ ^1
# v125: la onda del hacha (dke.hwg) pega su y al suelo (+0,2) en cada paso, subiendo y bajando con el relieve
execute if entity @s[tag=dke.hwg] if score @s dke.vw matches 1..105 at @s positioned over motion_blocking_no_leaves run tp @s ~ ~0.2 ~
execute if score @s dke.vw matches 105.. run particle poof
execute if score @s dke.vw matches 105.. run kill @s
execute unless entity @e[type=ender_dragon,limit=1] run kill @s
