# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v133: macro de sd/gw_start: guarda el bloque y pone el gateway con su marcador dke.sd.gw. Ejecutor: bloque enterrado. Forzar: /function dke:force/soul_drill
scoreboard players set $gok dke.sd 0
$execute if loaded $(i) 2 1 unless block ~ ~ ~ minecraft:end_gateway store success score $gok dke.sd run clone ~ ~ ~ ~ ~ ~ $(i) 2 1 replace
execute if score $gok dke.sd matches 1 run setblock ~ ~ ~ minecraft:end_gateway{Age:100L,ExactTeleport:1b} replace
$execute if score $gok dke.sd matches 1 run summon minecraft:marker ~0.5 ~0.5 ~0.5 {Tags:["dke.sd.gw","dke.sd.gwn"],data:{i:$(i)}}
scoreboard players set @e[type=minecraft:marker,tag=dke.sd.gwn] dke.sd 0
tag @e[type=minecraft:marker,tag=dke.sd.gwn] remove dke.sd.gwn
