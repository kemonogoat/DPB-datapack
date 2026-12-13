# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v97: fin del ataque: el cristal desaparece y el rayo de la torre se apaga. Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run dpbvfx flash ~ ~1 ~ ff2e4d 5 8
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.2
function dke:f1/beam_park
function dke:f1/lc_clean
function dke:f1/tower_end
