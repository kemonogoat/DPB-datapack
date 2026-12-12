# aborta FISSION/FURIOUS FISSION (sin dragon, o reinicio del planificador)
scoreboard players set $ffn dke.fi 0
kill @e[type=minecraft:marker,tag=dke.gsp.f]
kill @e[type=minecraft:marker,tag=dke.ffm]
function dke:fi/end
kill @e[type=minecraft:marker,tag=dke.sn]
schedule clear dke:fi/sn_loop
