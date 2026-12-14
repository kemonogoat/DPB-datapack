# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v148: tajo sorpresa fallado: quita la inmunidad (ebl/q_done), espada 3D del tajo, 15 de dano y empujon lejos del hacha (2 cargas de viento entre el jugador y el hacha); el hacha ya no se puede lanzar (dke.ebx.nt). Ejecutor: jugador del QTE, en su posicion (el hacha lleva dke.ebx.cur). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
function dke:ebl/q_done
tag @e[type=minecraft:item_display,tag=dke.ebx.cur] add dke.ebx.nt
execute positioned ~ ~1 ~ run function dke:ebl/sword_l
dpbvfx shape spark 1.4 0 FFA96A 0,1,0,0.6,0.2,0.6,0,6
playsound dke:ebl.sword1 hostile @a[distance=..32] ~ ~ ~ 2.8 1
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run damage @s 15.0 minecraft:mob_attack
execute facing entity @e[type=minecraft:item_display,tag=dke.ebx.cur,limit=1] feet rotated ~ 0 positioned ^ ^0.3 ^0.7 run summon minecraft:wind_charge ~ ~ ~ {Motion:[0.0,-1.0,0.0]}
execute facing entity @e[type=minecraft:item_display,tag=dke.ebx.cur,limit=1] feet rotated ~ 0 positioned ^ ^0.1 ^0.5 run summon minecraft:wind_charge ~ ~ ~ {Motion:[0.0,-1.0,0.0]}
