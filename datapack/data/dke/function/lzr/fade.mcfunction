# Ultimate v100: dibuja la estela con tamano $(s). Ejecutor: global. Forzar: /function dke:force/blast
$data modify storage dke:lzr fx.fs set value $(s)
scoreboard players set $n dke.lzr 0
execute as @e[type=minecraft:marker,tag=dke.lzr.org,limit=1] at @s rotated as @s run function dke:lzr/fray with storage dke:lzr fx
