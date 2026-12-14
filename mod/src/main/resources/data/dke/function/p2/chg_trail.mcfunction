# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# Ultimate v118: estela de la carga: dust $(c)/$(k) y llama de alma. Ejecutor: carga (item_display dke.chg). Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
$particle minecraft:dust{color:$(k),scale:2.0} ^ ^ ^-0.6 0.2 0.2 0.2 0 2 force @a[distance=..128]
$particle minecraft:dust{color:$(h),scale:0.9} ~ ~ ~ 0.05 0.05 0.05 0 1 force @a[distance=..128]
particle minecraft:soul_fire_flame ^ ^ ^-0.4 0.1 0.1 0.1 0.01 1 force @a[distance=..128]
