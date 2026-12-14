# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# el tridente cae y se clava: nace el vortice (marcador central dke.ev.c) en ese punto
tag @s remove dke.ev.f
scoreboard players add $vid dke.ev 1
scoreboard players operation @s dke.evv = $vid dke.ev
summon minecraft:marker ~ ~ ~ {Tags:["dke.ev","dke.ev.c","dke.ev.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ev.new] dke.evv = $vid dke.ev
scoreboard players set @e[type=minecraft:marker,tag=dke.ev.new] dke.evt 0
tag @e[type=minecraft:marker,tag=dke.ev.new] remove dke.ev.new
tp @s ^ ^ ^0.8
playsound minecraft:item.trident.hit_ground hostile @a[distance=..48] ~ ~ ~ 1.4 1
# rugido de wither
dpbvfx shape smoke 0.6 0 FF778B 0,0,0,0.3,0.3,0.3,0.05,10
playsound minecraft:entity.wither.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1
# onda expansiva negra (solo visual, radio 20)
# Ultimate v116: destello, grietas y onda animada. Forzar: /function dke:force/evolved_vortex
function dke:ev/land_fx with storage dke:ev fx
function dke:ev/sw_start
