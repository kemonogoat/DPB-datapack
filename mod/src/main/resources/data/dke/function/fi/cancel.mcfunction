# aborta FISSION/FURIOUS FISSION (sin dragon, o reinicio del planificador)
scoreboard players set $ffn dke.fi 0
# DPB mod 1.0.28: apaga la lanza de lineas del mod antes de quitar el marcador (si no, se quedaba hasta 10 ticks). Ejecutor: el de la linea siguiente. Forzar: /dpb attack golden_spear
execute as @e[type=minecraft:marker,tag=dke.gsp.f] at @s run dpbvfx lines spear ~ ~ ~ 8 0 FFB43D 0
kill @e[type=minecraft:marker,tag=dke.gsp.f]
kill @e[type=minecraft:marker,tag=dke.ffm]
function dke:fi/end
kill @e[type=minecraft:marker,tag=dke.sn]
schedule clear dke:fi/sn_loop
