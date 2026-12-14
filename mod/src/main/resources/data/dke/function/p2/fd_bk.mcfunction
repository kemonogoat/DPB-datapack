# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# ejecutor: beacon, en la posicion y rotacion de su brazo. Se coloca en el centro mirando como el brazo y camina el radio hacia delante (reutiliza ev/w1 y ev/w2). Explosion de creeper cargado al tocar a un jugador (vrt/mv_hit), como antes.
scoreboard players set $has dke.ev 1
tp @s ~ ~ ~ ~ ~
execute if score $q dke.ev matches 1.. at @s run function dke:ev/w1
execute if score $f dke.ev matches 1.. at @s run function dke:ev/w2
tag @a remove dke.f1bhit
execute at @s positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:vrt/mv_hit
execute if entity @a[tag=dke.f1bhit,limit=1] run scoreboard players set $has dke.ev 0
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
