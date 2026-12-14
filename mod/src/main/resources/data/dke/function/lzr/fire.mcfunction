# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# Ultimate v100: anade dke:lzr/fx_fire (sonido del disparo y origen de la estela). Ejecutor: dragon. Forzar: /function dke:force/blast
# Ejecutor: dragon, en su posicion. Laser de un solo tick desde la boca hasta la zona marcada (solo visual).
scoreboard players set $n dke.lzr 0
execute rotated ~ 0 positioned ^ ^1 ^-6 facing entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] feet run function dke:lzr/ray
function dke:lzr/fx_fire
# DPB mod 1.0.23: laser de la boca a la zona con VFX (cinta del color de la ronda + nucleo blanco que se apaga) en vez de particulas y de la estela lzr/fray. Ejecutor: dragon. Forzar: /dpb attack blast
execute rotated ~ 0 positioned ^ ^1 ^-6 run function dke:lzr/v_beam with storage dke:lzr fx
