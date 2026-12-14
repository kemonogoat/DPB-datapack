# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# Ultimate v118: estallido de la carga al caer: burst con anillo de radio $(r) y onda pequena. Ejecutor: punto de impacto (suelo). Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
$function dke:vfx/burst {r:$(r),c:"$(c)"}
function dke:vfx/swave
particle minecraft:soul_fire_flame ~ ~0.5 ~ 0.5 0.3 0.5 0.08 20 force @a[distance=..128]
