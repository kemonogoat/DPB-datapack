# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v198: a23: marcador de giro del laser (dke.cpnlr) bajo el dragon / ejecutor: dragon / forzar: /function dke:force/cp/a23
kill @e[type=minecraft:marker,tag=dke.cpnlr]
summon minecraft:marker ~ ~-1 ~ {Tags:["dke.cpn","dke.cpnlr"]}
playsound minecraft:block.bell.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.2
dpbvfx fx charge ~ ~-1 ~ ~ ~ ~ 3dff6e 3.5 20
scoreboard players set $lcx dke.f1 0
