# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v153: el hacha clavada ya esta en C (sin desfase -3,75 -4,74). Ejecutor: ver abajo. Forzar: /function dke:force/ender_blade
# Ultimate v151: castigo por no sacar el hacha en 4 s: fin del QTE (sin inmunidad), aparece la espada y corta sin poder esquivar ni bloquear (15 de dano siempre) y empuja lejos del hacha (cargas de viento); el hacha desaparece. Solo a quien hizo clic. Ejecutor: jugador del QTE, en su posicion. Forzar: /scoreboard players set @s dke.ebqw 1 durante la W
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @e[type=minecraft:item_display,tag=dke.ebq] if score @s dke.ebqi = $k dke.ebx run tag @s add dke.ebx.cur
function dke:ebl/q_done
execute positioned ~ ~1 ~ run function dke:ebl/sword_l
dpbvfx shape spark 1.4 0 FFA96A 0,1,0,0.6,0.2,0.6,0,6
dpbvfx puff flash ~ ~1 ~ 0 0 0 0 1 1 FFA96A
playsound dke:ebl.sword1 hostile @a[distance=..32] ~ ~ ~ 2.8 1
playsound dke:fx.ebl.swing hostile @a[distance=..32] ~ ~ ~ 2.5 0.9
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack
execute facing entity @e[type=minecraft:item_display,tag=dke.ebx.cur,limit=1] feet rotated ~ 0 positioned ^ ^0.3 ^0.7 run summon minecraft:wind_charge ~ ~ ~ {Motion:[0.0,-1.0,0.0]}
execute facing entity @e[type=minecraft:item_display,tag=dke.ebx.cur,limit=1] feet rotated ~ 0 positioned ^ ^0.1 ^0.5 run summon minecraft:wind_charge ~ ~ ~ {Motion:[0.0,-1.0,0.0]}
execute as @e[type=minecraft:item_display,tag=dke.ebx.cur] at @s run dpbvfx shape smoke 0.6 0 3A3A3A 0,1,0,0.6,0.8,0.6,0.02,30
execute as @e[type=minecraft:item_display,tag=dke.ebx.cur] run function dke:ebl/q_rm
