# Ultimate v172: VIENTO de Set of Fools (sustituye las particulas moradas que subian del anillo): cada 2 ticks nacen 2 rafagas en el anillo (lados opuestos, giro al azar del marcador) / ejecutor: marcador dke.ring (centro) con rotacion al azar / forzar: Set of Fools ($p1s 1..3)
$execute positioned ^ ^ ^$(R) positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.rwg","dke.rwgn"]}
$execute rotated ~180 0 positioned ^ ^ ^$(R) positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.rwg","dke.rwgn"]}
execute as @e[type=minecraft:marker,tag=dke.rwgn] at @s run function dke:ring/wg_init
