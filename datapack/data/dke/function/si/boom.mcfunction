# Ultimate v188 (huevo = block_display): el dragon y el ojo explotan en el cielo; queda el marcador dke.si.x para las chispas que caen / ejecutor: servidor (si/run, t 341) / forzar: automatico
# DPB mod 1.0.2h: la explosion es 100 bloques mas arriba (las alas suben hasta ahi, Intro.EXTRA_RISE)
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run summon minecraft:marker ~ ~100 ~ {Tags:["dke.si","dke.si.x"]}
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run function dke:si/boom_fx
kill @e[type=minecraft:block_display,tag=dke.si.e]
kill @e[type=minecraft:interaction,tag=dke.si.ei]
