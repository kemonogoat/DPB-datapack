# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# DPB mod 1.0.23: solo logica (el laser se dibuja con VFX beamto en lzr/fire). Recursivo: avanza 1 bloque por paso hasta la zona marcada (max 220). Ejecutor: dragon. Forzar: /dpb attack blast
scoreboard players add $n dke.lzr 1
execute if entity @e[type=minecraft:marker,tag=dke.lzr.zone,distance=..1.2,limit=1] run return run function dke:lzr/hit
execute unless score $n dke.lzr matches 220.. positioned ^ ^ ^1 run function dke:lzr/ray
