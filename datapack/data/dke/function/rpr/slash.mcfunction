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
particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1 force @a[distance=..96]
damage @s 10 minecraft:mob_attack by @n[type=minecraft:ender_dragon,tag=dke.rpr.mark]
