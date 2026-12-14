# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# VIRTUE-V t=41..100 (3 s): reloj de flame, flashes (3 por segundo), anillos que convergen y contacto con TODO el cuadrado grande de la figura (v128: +-4,82 en horizontal, antes radio 3 alrededor del beacon; toda la altura) -> explosion de creeper cargado. Ejecutor: global.
scoreboard players operation $mf dke.vrt = $t dke.vrt
scoreboard players remove $mf dke.vrt 41
scoreboard players operation $mf dke.vrt %= $20 dke.vrt
execute if score $mf dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/flash
execute if score $mf dke.vrt matches 7 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/flash
execute if score $mf dke.vrt matches 13 as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/flash
execute as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s run function dke:vrt/vconv
execute as @e[type=minecraft:marker,tag=dke.vrt.fig] at @s positioned ~-8 -64 ~-8 as @a[dx=16,dy=400,dz=16,gamemode=!spectator] unless score @s dke.vrt matches 1.. at @s run function dke:vrt/boom
function dke:vrt/corners
