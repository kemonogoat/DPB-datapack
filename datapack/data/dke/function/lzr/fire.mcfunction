# Ultimate v100: anade dke:lzr/fx_fire (sonido del disparo y origen de la estela). Ejecutor: dragon. Forzar: /function dke:force/blast
# Ejecutor: dragon, en su posicion. Laser de un solo tick desde la boca hasta la zona marcada (solo visual).
scoreboard players set $n dke.lzr 0
execute rotated ~ 0 positioned ^ ^1 ^-6 facing entity @e[type=minecraft:marker,tag=dke.lzr.zone,limit=1] feet run function dke:lzr/ray
function dke:lzr/fx_fire
