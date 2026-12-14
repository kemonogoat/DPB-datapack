# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: jugador marcado. k = rs/8 (1..5): impar = tajo izquierdo, par = derecho
scoreboard players operation $k dke.sq = $rs dke.sq
scoreboard players operation $k dke.sq /= $8 dke.sq
scoreboard players operation $k dke.sq %= $2s dke.sq
execute if score $k dke.sq matches 1 positioned ~ ~1 ~ run function dke:ebl/sword_l
execute if score $k dke.sq matches 0 positioned ~ ~1 ~ run function dke:ebl/sword_r
# Ultimate v115: la estela vieja (draw_l/draw_r) la sustituye rpr/trail; se suman fx.rpr.slash y fx.ebl.swing. Forzar: /function dke:force/reaper
playsound dke:fx.rpr.slash hostile @a[distance=..64] ~ ~ ~ 2.8 1
playsound dke:fx.ebl.swing hostile @a[distance=..64] ~ ~ ~ 1.8 0.8
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..64] ~ ~ ~ 2.8 1
dpbvfx shape spark 1.4 0 77FFE6 0,1,0
damage @s 10 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.rpr.mark]
