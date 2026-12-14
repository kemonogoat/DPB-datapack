# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# Ultimate v119: particulas de la carga en la cima de la torre. Ejecutor: cima de la torre. Forzar: /function dke:force/towertrident
$function dke:vfx/conv {c:"$(c)"}
particle minecraft:electric_spark ~ ~ ~ 1.2 1.2 1.2 0.2 6 force @a[distance=..160]
$execute if score $ta dke.tt matches 8 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 12 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 16 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 28 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 32 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 36 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 48 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 52 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
$execute if score $ta dke.tt matches 56 run function dke:vfx/ar_2 {c:"$(h)",s:1.4}
