# VIRTUE-V t=1: figura HORIZONTAL (plano del suelo, mirando hacia abajo: pitch 90, sin diagonal) centrada 10 bloques POR ENCIMA del jugador objetivo (v93). Ejecutor: global.
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
execute as @a[tag=dke.vrt.t,limit=1] at @s positioned ~ ~10 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.vrt.fig"],Rotation:[0.0f,90.0f]}
# DPB mod 1.0.6: posicion del jugador para los amagos (vrt/feint_v): $fx0/$fz0 = donde estaba en el ultimo amago (x100)
execute as @a[tag=dke.vrt.t,limit=1] store result score $fx0 dke.vrt run data get entity @s Pos[0] 100
execute as @a[tag=dke.vrt.t,limit=1] store result score $fz0 dke.vrt run data get entity @s Pos[2] 100
