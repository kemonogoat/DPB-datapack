# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.25: arreglada la chispa (la conversion de 1.0.24 dejo un vector local invalido y la funcion no cargaba) / DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
scoreboard players add $n dke.sq 1
dpbvfx shape glow 2 0 [1.000,0.050,0.050] 0,0,0,0.1,0.1,0.1,0,3
dpbvfx shape spark 1 0 A0E8FF 0,0,0,0.3,0.3,0.3,0,1
execute if predicate true_ending:chance/50_percent run dpbvfx puff spark ^ ^ ^ 0 0 0 0.3 1 1 77FFE6
execute positioned ~ ~-1 ~ if entity @a[tag=dke.rpr.t,distance=..1.6,limit=1] run scoreboard players set $rh dke.sq 1
# Ultimate v115: nucleo y espiral del rayo. Forzar: /function dke:force/reaper
function dke:rpr/ray_fx with storage dke:rpr fx
execute unless block ~ ~ ~ #true_ending:air run return 0
execute unless score $n dke.sq matches 300.. positioned ^ ^ ^1 run function dke:rpr/ray
