# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v127: explosion de la X: destello, anillo blanco y ONDA EXPANSIVA ROSA (ui/wave); quitadas las grietas amarillas/rojas del suelo. Ejecutor: marcador dke.ui.c (rotado como el). Forzar: /function dke:force/ugly_impact
dpbvfx puff flash ~ ~3.9 ~ 0 0 0 0 1 1 FFFFFF
execute positioned ~ ~3.9 ~ run function dke:vfx/ar_4 {c:"[1.0,1.0,1.0]",s:2.0}
playsound dke:fx.ebl.swing hostile @a[distance=..64] ~ ~ ~ 2 0.7
summon minecraft:marker ~ ~ ~ {Tags:["dke.ui.wave","dke.ui.wnew"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.ui.wnew] dke.ui 0
tag @e[type=minecraft:marker,tag=dke.ui.wnew] remove dke.ui.wnew
