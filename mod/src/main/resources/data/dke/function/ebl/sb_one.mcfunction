# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v146: animacion de la espada bloqueada: tick 1 entra (3 ticks); tick 4 choque (chispas, sonido); desde el 5 sale expulsada hacia fuera girando en arco (ebl/sb_fly) y se clava en el suelo (ebl/sb_land); clavada 2 s y desaparece. Ejecutor: item_display dke.ebl.sb, en su posicion. Forzar: /function dke:force/ender_blade y acertar el QTE
# Ultimate v145: antes rebotaba y temblaba
scoreboard players add @s dke.ebx 1
execute if entity @s[tag=dke.ebl.sbs] run return run function dke:ebl/sb_stuck
execute if entity @s[tag=dke.ebl.sbf] run return run function dke:ebl/sb_fly
execute if score @s dke.ebx matches 1 run tp @s ~ ~ ~ 0 0
execute if score @s dke.ebx matches 4 run dpbvfx shape spark 1 0 A0E8FF 0,0.3,0,0.6,0.3,0.6,0.9,40
execute if score @s dke.ebx matches 4 run dpbvfx shape spark 1 0 FFF2B0 0,0.3,0,0.5,0.3,0.5,0.6,25
execute if score @s dke.ebx matches 4 run dpbvfx puff flash ~ ~0.3 ~ 0 0 0 0 1 1 FFA96A
execute if score @s dke.ebx matches 4 run playsound minecraft:block.anvil.land hostile @a[distance=..32] ~ ~ ~ 0.8 1.8
execute if score @s dke.ebx matches 4 run data merge entity @s {teleport_duration:1}
execute if score @s dke.ebx matches 4 run scoreboard players set @s dke.eblL 90
execute if score @s dke.ebx matches 4 run tag @s add dke.ebl.sbf
execute if score @s dke.ebx matches 4 if entity @s[tag=dke.ebl.sbl] run tp @s ~ ~ ~ -45 0
execute if score @s dke.ebx matches 4 if entity @s[tag=dke.ebl.sbr] run tp @s ~ ~ ~ 45 0
execute if score @s dke.ebx matches 4 run playsound minecraft:item.trident.throw hostile @a[distance=..32] ~ ~ ~ 1.2 0.7
