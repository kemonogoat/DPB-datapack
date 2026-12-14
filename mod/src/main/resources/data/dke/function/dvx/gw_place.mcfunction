# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v112: guarda el bloque en el hueco $(i) y pone el end_gateway con un marcador que lo quitara. No hace nada si el hueco no esta cargado o ya hay un gateway. Ejecutor: impacto, posicion: bloque enterrado. Forzar: /function dke:force/dive_combo
scoreboard players set $gok dke.sq 0
$execute if loaded $(i) 2 0 unless block ~ ~ ~ minecraft:end_gateway store success score $gok dke.sq run clone ~ ~ ~ ~ ~ ~ $(i) 2 0 replace
execute if score $gok dke.sq matches 1 run setblock ~ ~ ~ minecraft:end_gateway{Age:100L,ExactTeleport:1b} replace
$execute if score $gok dke.sq matches 1 run summon minecraft:marker ~0.5 ~0.5 ~0.5 {Tags:["dke.dvgw","dke.dvgw_n"],data:{i:$(i)}}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvgw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvgw_n] remove dke.dvgw_n
