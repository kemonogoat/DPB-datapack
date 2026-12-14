# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# VIRTUE-V t=1: figura HORIZONTAL (plano del suelo, mirando hacia abajo: pitch 90, sin diagonal) centrada 10 bloques POR ENCIMA del jugador objetivo (v93). Ejecutor: global.
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
execute as @a[tag=dke.vrt.t,limit=1] at @s positioned ~ ~10 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.vrt.fig"],Rotation:[0.0f,90.0f]}
