# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# v351: bucle de la supernova (cada tick mientras haya marcadores)
execute as @e[type=minecraft:marker,tag=dke.sn] at @s run function dke:fi/sn_tick
execute if entity @e[type=minecraft:marker,tag=dke.sn,limit=1] run schedule function dke:fi/sn_loop 1t replace
