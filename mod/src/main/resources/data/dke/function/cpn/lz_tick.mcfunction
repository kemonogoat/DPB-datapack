# DPB mod 1.0.51: el laser va por cpn/lz_beam (laser 16 + charcos de lava morada; DPB mod 1.0.52) / ejecutor: dragon / forzar: /dpb attack cp/a23
# DPB mod 1.0.17: a23: gira el laser 1.4 grados/tick; el haz es el de t31 (f1/lc_beam): se desvanece mientras apunta fuera de la isla y vuelve al tocarla / ejecutor: dragon / forzar: /function dke:force/cp/a23
scoreboard players operation $lzc dke.f1 = $t dke.f1
scoreboard players remove $lzc dke.f1 21
scoreboard players operation $lzc dke.f1 *= #14 dke.f1
scoreboard players operation $lzd dke.f1 = $lzy dke.f1
scoreboard players operation $lzd dke.f1 -= $lzc dke.f1
execute store result storage dke:f1 lc.y float 0.1 run scoreboard players get $lzd dke.f1
execute store result storage dke:f1 lc.p float 0.1 run scoreboard players get $lzp dke.f1
execute as @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] run function dke:f1/lc_rot with storage dke:f1 lc
execute as @e[type=minecraft:marker,tag=dke.cpnlr,limit=1] at @s rotated as @s positioned ^ ^ ^6 run function dke:cpn/lz_beam
