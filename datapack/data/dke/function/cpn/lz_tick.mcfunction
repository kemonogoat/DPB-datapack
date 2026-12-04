# Ultimate v198: a23: gira el laser 1.4 grados/tick y lanza el rayo de TRU.E (f1/lc_ray: mismo dano e impacto que t31) / ejecutor: dragon / forzar: /function dke:force/cp/a23
scoreboard players operation $lzc dke.f1 = $t dke.f1
scoreboard players remove $lzc dke.f1 21
scoreboard players operation $lzc dke.f1 *= #14 dke.f1
scoreboard players operation $lzd dke.f1 = $lzy dke.f1
scoreboard players operation $lzd dke.f1 -= $lzc dke.f1
execute store result storage dke:f1 lc.y float 0.1 run scoreboard players get $lzd dke.f1
execute store result storage dke:f1 lc.p float 0.1 run scoreboard players get $lzp dke.f1
execute as @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run function dke:f1/lc_rot with storage dke:f1 lc
execute as @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] at @s rotated as @s positioned ^ ^ ^6 run function dke:f1/lc_ray
execute at @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.5} ~ ~ ~ 0.6 0.6 0.6 0 4 force @a[distance=..128]
