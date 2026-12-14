# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# aborta FISSION/FURIOUS FISSION (sin dragon, o reinicio del planificador)
scoreboard players set $ffn dke.fi 0
# DPB mod 1.0.28: apaga la lanza de lineas del mod antes de quitar el marcador (si no, se quedaba hasta 10 ticks). Ejecutor: el de la linea siguiente. Forzar: /dpb attack golden_spear
execute as @e[type=minecraft:marker,tag=dke.gsp.f] at @s run dpbvfx lines spear ~ ~ ~ 8 0 FFB43D 0
kill @e[type=minecraft:marker,tag=dke.gsp.f]
kill @e[type=minecraft:marker,tag=dke.ffm]
# DPB mod 1.0.33: apaga la carga de lineas (vida 0). Ejecutor: dragon de la fision. Forzar: /dpb attack ender_fission y /dpb attack cp/stop
execute as @e[type=minecraft:ender_dragon,tag=dke.fi.mark] run dpbvfx lines charge ~ ~ ~ 1 0 FF8A1A 0
function dke:fi/end
kill @e[type=minecraft:marker,tag=dke.sn]
schedule clear dke:fi/sn_loop
